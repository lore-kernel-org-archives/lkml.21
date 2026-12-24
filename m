Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091843;
	b=XC4+GWNaPhLJ92mi70u+yjdwPKWwFcduqIfplZIvaffZv73ewPuKnD2A5QiEjOXBs5WO
	 urT/XEtF2OXEFM1504Tpl27E7JXPfh0GcbugAq0xQhQDGWMHSQjymrUFVMBtdm3ooSw1q
	 VHTAzGlnPry9KSYu6j1eSHaWtaqZBCvzLChd6Xp03garzW47vQ5TmnT1MPRorDHtfFFOP
	 x7ooTUfnzwEFhfW/ZejPDAxpbM4EXrSoPegzgtZpDlJzN+sfxB6nEFTziDg1NKoGof6wd
	 gz14xQK+8fyP5LKn7SAbhv2C//5PpnPbU8XkO27m/FJattQQ/HzNACog4Pawc8tOqnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091843;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=uoV+DYKa109PoJY5TLnaK9i4KmMlStt2G4IdG5o9LCI=;
	b=zG0oCDNBQYrWEbNwPo5Zua5ZyhBn7FIhz27xyequJFi5cIpu4GaoZj9seNUAqUSGhVyK
	 ZWknyeRPGly814SO02rsYlI3MRGQXL5iQgWMVzTLsh2t9NeV0np9vr9w+6LYj56OHaFIh
	 t/d8IqekIAv2tevT1d8kl+8hzR6lhVvlkr90fDc7vB9WMbDfEu9JPH+AjQmeDeMRe6/iC
	 wYWVdM9zFZ1TYOgKJQ4k9GCGSEWt01bKRZR56/nki4Q29TzG3F9xEcVPLh3+eOhMtHQ/Y
	 kbco76q6F4ZqQWgEa5IT6Jzai8KtBvpSeoo/HWqAjsMNjXxdM6pLbg7jbBGCJ6feCWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvTbCPVD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E0E606A339;
	Thu, 24 Dec 2026 05:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvTbCPVD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D30231F000DD;
	Thu, 24 Dec 2026 05:57:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798091843;
	bh=uoV+DYKa109PoJY5TLnaK9i4KmMlStt2G4IdG5o9LCI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BvTbCPVDX1GaKFPaeFFen0x8pZWXvkNyc7TR8NWyCSTp9HyWnLlqPY9STN1i3ar1z
	 Iz68erNRRSbMtjsMxsVArE4QNnpNG4429K9U6WFzNQK6ykzcfY3hEE4YQDeWh8YUhk
	 oUgCFL5pxdie573kGyJ78Whs7AQus6I92G9wE3xcSZTp1OfWdpzmJbKvh11u8nolm5
	 sqTqVF7JRdF9bUjLAdCutZ3PJnQe4io8Faeruy9CcTisvKFK+1BregE9/77bs856WS
	 NtikKD/juWqDK9q8aDnWJZlwPwTb+ck8q9VuI+7RMfyLoRSyqhIMGYG3MV2AT4thIA
	 RXmmjhkVZSM2g==
Subject: Re: [PATCH net-next v2] ice: remove unused smp_mb__before_atomic() in
 ice_is_arfs_using_perfect_flow()
From: netdev-bot+sashiko@kernel.org
To: wangyang25@otcaix.iscas.ac.cn
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, kuba@kernel.org
Date: Thu, 24 Dec 2026 05:57:22 +0000
Message-ID: <179809184239.179043.8846016813971340437@kernel.org>
In-Reply-To: <179790806011.1290947.15861643170537249683@otcaix.iscas.ac.cn>
References: <179790806011.1290947.15861643170537249683@otcaix.iscas.ac.cn>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message gets the barrier semantics backwards.
- [Low] The commit body (above the '---' line) opens with "The earlier
  patch proposed replacing smp_mb__before_atomic() with smp_rmb() in…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is in the
  function being edited.

--

ice: remove unused smp_mb__before_atomic() in ice_is_arfs_using_perfect_flow()

This patch removes the smp_mb__before_atomic() call and its comment from
ice_is_arfs_using_perfect_flow(). The barrier has no matching write-side
barrier in ice_arfs_update_active_fltr_cntrs(). This is v2, which replaces
an earlier proposal to change the barrier to smp_rmb().

> The earlier patch proposed replacing smp_mb__before_atomic() with
> smp_rmb() in ice_is_arfs_using_perfect_flow(). On closer inspection,

[Severity: Low]
This isn't a bug, but "the earlier patch" means v1 of this submission,
which was never merged. Once this is applied, that phrase won't point to
anything in the tree.

Could this move below the --- line, next to the "Changes in v2" notes, so
the changelog explains the removal on its own?

> Because atomic_read() is not an atomic RMW operation, the existing
> smp_mb__before_atomic() is a no-op on weakly ordered architectures, and
> replacing it with smp_rmb() would add an unpaired hardware barrier.

[Severity: Medium]
Is this description accurate? It looks like the reverse is true.

The generic fallback in include/asm-generic/barrier.h is a full barrier:

#define __smp_mb__before_atomic()	__smp_mb()

Only strongly ordered architectures replace it with something weaker. For
example, arch/x86/include/asm/barrier.h has:

#define __smp_mb__before_atomic()	do { } while (0)

s390, sparc64 and xtensa use barrier(), and some MIPS LL/SC
configurations override it too. arm64, arm, powerpc, riscv and loongarch
don't override it, so they get a full smp_mb() (dmb ish / sync /
fence rw,rw).

That means this patch removes a real hardware fence on weakly ordered
architectures, not a no-op. The removal itself looks fine: nothing on the
write side pairs with it, and smp_mb__before_atomic() has no defined
meaning before a non-RMW atomic_read().

Could the commit message be reworded so it doesn't say the generated code
is unchanged on weakly ordered architectures?

> diff --git a/drivers/net/ethernet/intel/ice/ice_arfs.c b/drivers/net/ethernet/intel/ice/ice_arfs.c
> index 46f4b2940b41f..165862d531226 100644
> --- a/drivers/net/ethernet/intel/ice/ice_arfs.c
> +++ b/drivers/net/ethernet/intel/ice/ice_arfs.c
> @@ -34,8 +34,6 @@ ice_is_arfs_using_perfect_flow(struct ice_hw *hw, enum ice_fltr_ptype flow_type)
>  
>  	arfs_fltr_cntrs = vsi->arfs_fltr_cntrs;
>  
> -	/* active counters can be updated by multiple CPUs */
> -	smp_mb__before_atomic();
>  	switch (flow_type) {
>  	case ICE_FLTR_PTYPE_NONF_IPV4_UDP:
>  		return atomic_read(&arfs_fltr_cntrs->active_udpv4_cnt) > 0;

[Severity: High]
This is a pre-existing issue that this patch didn't introduce, but since
the patch edits this function: can arfs_fltr_cntrs be NULL here?

ice_init_arfs() returns void. If any of its allocations fail, it returns
with vsi->arfs_fltr_cntrs still NULL:

drivers/net/ethernet/intel/ice/ice_arfs.c:ice_init_arfs() {
    ...
	arfs_fltr_list = kzalloc_objs(*arfs_fltr_list, ICE_MAX_ARFS_LIST);
	if (!arfs_fltr_list)
		return;

	if (ice_init_arfs_cntrs(vsi))
		goto free_arfs_fltr_list;
    ...
}

ice_init_arfs_cntrs() also resets it to NULL when its second allocation
fails:

	vsi->arfs_last_fltr_id = kzalloc_obj(*vsi->arfs_last_fltr_id);
	if (!vsi->arfs_last_fltr_id) {
		kfree(vsi->arfs_fltr_cntrs);
		vsi->arfs_fltr_cntrs = NULL;
		return -ENOMEM;
	}

The callers (ice_vsi_cfg_def(), ice_set_features() and ice_rebuild_arfs())
never learn about the failure. In ice_set_features(), flow director is
already enabled at that point:

		ice_vsi_manage_fdir(vsi, ena);
		ena ? ice_init_arfs(vsi) : ice_clear_arfs(vsi);

So ICE_FLAG_FD_ENA stays set, and ice_add_fdir_ethtool() checks only that
flag.

ice_fdir_create_dflt_rules() has already filled in fdir_seg for
tcp4/udp4/tcp6/udp6. Suppose a later ethtool -N uses a non-default input
set for one of those flow types while no FDir filters use it. The call
goes through:

ice_add_ntuple_ethtool()
  ice_cfg_fdir_xtrct_seq()
    ice_fdir_set_hw_fltr_rule()
      ice_is_arfs_using_perfect_flow()
        atomic_read(&arfs_fltr_cntrs->active_tcpv4_cnt)

At that point it reaches this check in ice_fdir_set_hw_fltr_rule():

		if (hw->fdir_fltr_cnt[flow]) {
			...
		}

		if (ice_is_arfs_using_perfect_flow(hw, flow)) {

Would this dereference a NULL arfs_fltr_cntrs?

Other aRFS paths, such as ice_clear_arfs() and ice_is_arfs_active(), test
vsi->arfs_fltr_list first. Should this function have a similar check
before reading the counters?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179790806011.1290947.15861643170537249683%40otcaix.iscas.ac.cn
