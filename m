Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869287;
	b=e+yqP73kBr9ZjZvB0akEf1Ngk0lrRK4Kz5cfcbYtfxHr7/rzuoMt2ExMWYzqnPK0vuPl
	 ypSCogaSubtmFpeHgiAlAbtARbOtQC6iGrZ34yjIIuytWFKpSLzq3i5VWvdvQ9+UxY57B
	 9gg6Qqbxn4acB/VY73mmgt0u8OQp/Qx9OBA2TDuN9wzSKGhznYp8JUCrd5R+m9A7wB39W
	 AhEnxfaY8OKeR0gVVHWQWdmr8fPLEqrNB0innUHakOiBD1mKVc6RHbpQGwwlzBEekzq2o
	 eeAmF6Cfeec2nTo1aKTQaua7NqosGY22fQim4eGDjVmHxhZnikBlNOkSUrLDPAQdcSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869287;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=szfnNa6GUBbE5nEwFFP8CpcNb2MHJkho4rmR5FqZRa8=;
	b=1HUoY3CR5HgxVoatkZRx8+2gQDQpaR4izRtvHGfV+fvAoi5/7DgoIPJrfkh6OaGY7qjP
	 04psJQfKR5rN5eXxLFuUaVYd8iyk2yU53Bse3wjH7zK1iBWAHhLsAENNVO0z5Aeogxm5x
	 /qf3U6DvdhYmbp7zFgWmjXkgiqDOZTKl/CUdkTF3ryDSUVVGYhoPKAmGjicOsYCTYNxBa
	 V61h3K4FHhXl+gvQU5rXvSvZMRsyk1rH509Jq74Gm56m4Q7QjhR8Ix4MBKQ+06ogH4tsh
	 8gVBMQnNMdqBTzNXuhyUmmklu18QGoY3NXXQN8rc5IeZQptK8kTqpScRJrtJ7uGEyvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Ejkx0cbO;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 379CE606A333;
	Mon, 21 Dec 2026 16:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 379CE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Ejkx0cbO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=szfnNa6GUBbE5nEwFFP8CpcNb2MHJkho4rmR5FqZRa8=;
	b=Ejkx0cbOsEqQWzEaslzRPn5tfj2XGA1W91VQCYhU4LkqT/TWKoyb2jmuZA++ta
	zO892A5TI+UzTINbRjMiUDbuAFgu2RwzZqxysnwwFNDvSpCKUHe9e6wLLNMFUse8
	prQ4uscTIHWkoLC/4ommsiyBQ8hFmKs2Z0Px7cfBe9NX0=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgA3LBfhTilrynqLAA--.55134S2;
	Tue, 22 Dec 2026 00:08:01 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wAH8undTilrmB8yAQ--.49448S2;
	Tue, 22 Dec 2026 00:07:59 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [BUG] ice: lock inversion between rtnl, devlink, and vfs.table_lock
Date: Tue, 22 Dec 2026 00:07:57 +0800
Message-ID: <179786927792.243262.1910643588047344726@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgA3LBfhTilrynqLAA--.55134S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW3Gw4DtF4rZFW5AFW5Cw48WFg_yoW7uw15pr
	ZagFy7Gr17Xa4jgw4DWw18ArW7Ww4DKr4UKr1IkF4rAa1rAryFqF1UK34fCFyrCrZrC3ZI
	vFyqvw1xua1DJa7anT9S1TB71UUUUjJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUB2b7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vE
	x4A2jsIE14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2kKe7AKxV
	WUAVWUtwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY
	07AIYIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VCjz48v1sIEY20_GF
	4lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4kS14v26r1q6r43MxkI
	ecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AGY7Cv6cx26r4xMxC20s026xCaFV
	Cjc4AY6r1j6r4UMxCIbckI1I0E14v26r126r1DMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2Iq
	xVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42
	IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY
	6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aV
	CY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjxUTfHjUUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQUICGspRmUBGgAAs+

Hi,

During source inspection of Linux v7.4-rc4 (7cd8495c0f16), I noticed a
lock-ordering inversion in the ice driver involving rtnl_mutex, the
devlink instance lock (devl_lock), pf->vfs.table_lock, and the switchdev
bridge workqueue (br_offloads->wq / ice_eswitch_br_update_work).

I am sending this as a bug report rather than a patch because fixing it
cleanly depends on the intended lock hierarchy between rtnl_mutex,
devl_lock(devlink), and pf->vfs.table_lock across DCB/MQPRIO teardown
and SR-IOV / switchdev VF setup and teardown.

1. Lock order A: rtnl_mutex -> devl_lock -> pf->vfs.table_lock
--------------------------------------------------------------
When configuring multiple traffic classes via ndo_setup_tc or DCBNL
under rtnl_lock(), ice tears down the devlink rate tree:

  [caller holds rtnl_mutex]
  - ice_setup_tc_mqprio_qdisc()
      (drivers/net/ethernet/intel/ice/ice_main.c:9182)
    or ice_pf_dcb_cfg() when num_tc > 1, e.g. from DCBNL ops in
      drivers/net/ethernet/intel/ice/ice_dcb_nl.c:290,848,950,994
      (drivers/net/ethernet/intel/ice/ice_dcb_lib.c:372)
  -> ice_tear_down_devlink_rate_tree(pf)
      (drivers/net/ethernet/intel/ice/devlink/devlink.c:692)
    -> devl_lock(devlink)
      (drivers/net/ethernet/intel/ice/devlink/devlink.c:700)
    -> mutex_lock(&pf->vfs.table_lock)
      (drivers/net/ethernet/intel/ice/devlink/devlink.c:701)

Note that ice_dcb_process_lldp_set_mib_change()
(drivers/net/ethernet/intel/ice/ice_dcb_lib.c:1108) also acquires
rtnl_lock() -> ice_pf_dcb_recfg() (:1119) -> ice_dcb_noncontig_cfg()
(:764) -> ice_dcb_sw_dflt_cfg() (:716) -> ice_pf_dcb_cfg() (:667),
though ice_dcb_sw_dflt_cfg() configures 1 TC so it does not enter the
num_tc > 1 branch at ice_dcb_lib.c:366. However, the DCBNL and
ice_setup_tc_mqprio_qdisc() paths do reach
ice_tear_down_devlink_rate_tree() while holding rtnl_mutex.

2. Lock order B: pf->vfs.table_lock -> devl_lock -> rtnl_mutex
--------------------------------------------------------------
Conversely, both SR-IOV VF enable (on error rollback) and SR-IOV VF
teardown acquire pf->vfs.table_lock before devl_lock(devlink), and then
wait on br_offloads->wq and acquire rtnl_lock():

  Path B1 (SR-IOV enable error path in switchdev mode):
  ice_sriov_configure()
      (drivers/net/ethernet/intel/ice/ice_sriov.c:1041)
  -> ice_pci_sriov_ena() (ice_sriov.c:812)
  -> ice_ena_vfs()
    -> mutex_lock(&pf->vfs.table_lock) (ice_sriov.c:760)
    -> ice_start_vfs() (ice_sriov.c:467, :776)
      -> ice_eswitch_attach_vf() (ice_sriov.c:488)
        -> devl_lock(devlink)
            (drivers/net/ethernet/intel/ice/ice_eswitch.c:519)
        -> ice_eswitch_attach() (ice_eswitch.c:455, :520)
          -> [err_create_repr] ice_eswitch_disable_switchdev()
              (ice_eswitch.c:328, :494)
            -> ice_eswitch_br_offloads_deinit()
                (ice_eswitch.c:330)
              -> cancel_delayed_work_sync(&br_offloads->update_work)
                  (drivers/net/ethernet/intel/ice/ice_eswitch_br.c:1239)
              -> destroy_workqueue(br_offloads->wq)
                  (ice_eswitch_br.c:1243)
              -> rtnl_lock() (ice_eswitch_br.c:1249)

  Path B2 (SR-IOV VF teardown in switchdev mode):
  ice_free_vfs()
    -> mutex_lock(&pf->vfs.table_lock) (ice_sriov.c:154)
    -> ice_eswitch_detach_vf() (ice_sriov.c:159)
      -> devl_lock(devlink) (ice_eswitch.c:591)
      -> ice_eswitch_detach() (ice_eswitch.c:552, :592)
        -> ice_eswitch_disable_switchdev() (ice_eswitch.c:560)
          -> ice_eswitch_br_offloads_deinit() (ice_eswitch.c:330)
            -> cancel_delayed_work_sync / destroy_workqueue / rtnl_lock()

  Meanwhile, br_offloads->update_work runs on br_offloads->wq:
  ice_eswitch_br_update_work() (ice_eswitch_br.c:1276)
  -> ice_eswitch_br_update() (ice_eswitch_br.c:1254, :1282)
    -> rtnl_lock() (ice_eswitch_br.c:1262)

There are two interlocking inversions here:
1) devl_lock(devlink) vs pf->vfs.table_lock:
   ice_tear_down_devlink_rate_tree() takes devl_lock -> vfs.table_lock,
   whereas ice_ena_vfs() and ice_free_vfs() take vfs.table_lock ->
   devl_lock.
2) rtnl_mutex vs pf->vfs.table_lock / devl_lock / br_offloads->wq:
   ndo_setup_tc / DCBNL hold rtnl_mutex while calling
   ice_tear_down_devlink_rate_tree(), whereas VF enable/free paths hold
   vfs.table_lock and devl_lock while synchronously flushing
   br_offloads->update_work (which takes rtnl_lock()) and calling
   rtnl_lock() directly in ice_eswitch_br_offloads_deinit().

3. Questions and possible fix directions
----------------------------------------
Before proposing a patch, could maintainers clarify the intended lock
ordering across rtnl_mutex, devl_lock(devlink), and pf->vfs.table_lock?

Possible directions:
1) Enforce a consistent order where devl_lock(devlink) (and rtnl_mutex,
   when needed) is always taken outside pf->vfs.table_lock, or avoid
   holding pf->vfs.table_lock across ice_eswitch_attach_vf() /
   ice_eswitch_detach_vf() / ice_eswitch_br_offloads_deinit() (for
   instance, by using VF references or moving switchdev representor
   attach/detach and bridge offload teardown outside vfs.table_lock).
2) In ice_tear_down_devlink_rate_tree(), check whether devl_lock()
   must wrap pf->vfs.table_lock or whether VF rate leaves can be
   collected or detached under an ordering compatible with SR-IOV
   setup/teardown, and ensure rtnl_mutex is not nested inside
   devl_lock / vfs.table_lock during ice_eswitch_br_offloads_deinit().

I have not reproduced this on hardware; it was found by code
inspection against v7.4-rc4. Any guidance on the preferred locking
hierarchy would be appreciated.

Thanks.

