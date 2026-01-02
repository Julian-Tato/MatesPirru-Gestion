<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="Presentacion.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    </asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    
    <div class="max-w-[1200px] mx-auto flex flex-col gap-8">
        
        <div class="flex justify-end">
             <asp:LinkButton ID="btnNuevoPedido" runat="server" CssClass="bg-primary text-white hover:bg-[#d66e0b] px-4 py-2 rounded-lg text-sm font-semibold transition-colors shadow-sm shadow-primary/30 flex items-center gap-2">
                <span class="material-symbols-outlined text-[18px]">add</span>
                Nuevo Pedido
            </asp:LinkButton>
        </div>

        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
            <div class="flex flex-col gap-1 rounded-xl p-5 bg-white dark:bg-[#1a120b] border border-[#e6e0db] dark:border-[#3a3025] shadow-sm">
                <div class="flex justify-between items-start">
                    <p class="text-[#897561] text-sm font-medium">Valor Inventario</p>
                    <span class="material-symbols-outlined text-green-600 bg-green-50 rounded p-1 text-[20px]">trending_up</span>
                </div>
                <p class="text-[#181411] dark:text-white text-2xl font-bold tracking-tight mt-2">
                    <asp:Label ID="lblTotalDinero" runat="server" Text="$4.5M"></asp:Label>
                </p>
            </div>
            
            <div class="flex flex-col gap-1 rounded-xl p-5 bg-white dark:bg-[#1a120b] border border-[#e6e0db] dark:border-[#3a3025] shadow-sm">
                <div class="flex justify-between items-start">
                    <p class="text-[#897561] text-sm font-medium">Unidades Totales</p>
                    <span class="material-symbols-outlined text-blue-600 bg-blue-50 rounded p-1 text-[20px]">inventory_2</span>
                </div>
                <p class="text-[#181411] dark:text-white text-2xl font-bold tracking-tight mt-2">
                    <asp:Label ID="lblTotalUnidades" runat="server" Text="1,240"></asp:Label>
                </p>
            </div>

            <div class="flex flex-col gap-1 rounded-xl p-5 bg-white dark:bg-[#1a120b] border border-[#e6e0db] dark:border-[#3a3025] shadow-sm">
                <div class="flex justify-between items-start">
                    <p class="text-[#897561] text-sm font-medium">Pedidos Pendientes</p>
                    <span class="material-symbols-outlined text-primary bg-orange-50 rounded p-1 text-[20px]">local_shipping</span>
                </div>
                <p class="text-[#181411] dark:text-white text-2xl font-bold tracking-tight mt-2">
                    <asp:Label ID="lblPedidosPendientes" runat="server" Text="12"></asp:Label>
                </p>
            </div>

            <div class="flex flex-col gap-1 rounded-xl p-5 bg-red-50 dark:bg-red-900/20 border border-red-100 dark:border-red-900/30 shadow-sm">
                <div class="flex justify-between items-start">
                    <p class="text-red-700 dark:text-red-300 text-sm font-medium">Alertas Stock</p>
                    <span class="material-symbols-outlined text-red-600 bg-white/50 rounded p-1 text-[20px]">warning</span>
                </div>
                <p class="text-red-800 dark:text-red-200 text-2xl font-bold tracking-tight mt-2">
                    <asp:Label ID="lblAlertasStock" runat="server" Text="3"></asp:Label>
                </p>
            </div>
        </div>

        <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">
            
            <div class="lg:col-span-2 flex flex-col gap-8">
                <div class="bg-white dark:bg-[#1a120b] rounded-xl border border-[#e6e0db] dark:border-[#3a3025] shadow-sm flex flex-col overflow-hidden">
                    <div class="px-6 py-5 border-b border-[#e6e0db] dark:border-[#3a3025] flex justify-between items-center">
                        <h3 class="text-[#181411] dark:text-white text-lg font-bold">Más Vendidos</h3>
                        <a href="#" class="text-primary text-sm font-semibold hover:underline">Ver todos</a>
                    </div>
                    <div class="p-0 overflow-x-auto">
                        <table class="w-full text-left text-sm">
                            <thead class="bg-[#f8f7f6] dark:bg-[#2c241b] text-[#897561] font-medium uppercase text-xs">
                                <tr>
                                    <th class="px-6 py-3">Producto</th>
                                    <th class="px-6 py-3">Stock</th>
                                    <th class="px-6 py-3">Ventas</th>
                                    <th class="px-6 py-3 text-right">Ingresos</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-[#e6e0db] dark:divide-[#3a3025]">
                                <tr class="hover:bg-[#fcfbfb] dark:hover:bg-[#221910] transition-colors">
                                    <td class="px-6 py-4 font-semibold">Mate Imperial Premium</td>
                                    <td class="px-6 py-4">45 u.</td>
                                    <td class="px-6 py-4">120</td>
                                    <td class="px-6 py-4 text-right font-semibold">$850k</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <div class="flex flex-col gap-8">
                <div class="bg-white dark:bg-[#1a120b] rounded-xl border border-red-100 dark:border-red-900/30 shadow-sm flex flex-col overflow-hidden">
                    <div class="px-5 py-4 border-b border-red-50 dark:border-red-900/20 bg-red-50/50 dark:bg-red-900/10 flex justify-between items-center">
                        <div class="flex items-center gap-2">
                            <span class="material-symbols-outlined text-red-600 text-xl">warning</span>
                            <h3 class="text-[#181411] dark:text-white text-base font-bold">Stock Bajo</h3>
                        </div>
                    </div>
                    <div class="p-0 divide-y divide-[#e6e0db] dark:divide-[#3a3025]">
                        
                        <div class="p-4 hover:bg-[#fcfbfb] dark:hover:bg-[#221910]">
                            <div class="flex justify-between items-start mb-2">
                                <div>
                                    <p class="text-sm font-bold text-[#181411] dark:text-white">Bombilla Pico de Loro</p>
                                    <p class="text-xs text-[#897561]">Acero Inoxidable</p>
                                </div>
                                <div class="text-right">
                                    <p class="text-lg font-bold text-red-600 leading-none">5</p>
                                    <p class="text-[10px] text-[#897561]">Min: 15</p>
                                </div>
                            </div>
                            <asp:Button ID="btnReponer" runat="server" Text="Reponer" CssClass="w-full mt-1 py-1.5 rounded text-xs font-semibold text-primary bg-primary/10 hover:bg-primary hover:text-white transition-colors cursor-pointer" />
                        </div>

                    </div>
                </div>
            </div>

        </div>
    </div>

</asp:Content>
