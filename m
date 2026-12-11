Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001418;
	b=k30b8Ny76ueshUuGBMB1TEpHjthV60+xw2Rt6Z/lSwlzlEAu9KHQly3e6qOFyKmI9HAU
	 Qf5E8vYYKD6lc9jjRxx7ogqXcNFFYRf0sSvoltNtySMwo6jsDCQtCoGCm4RTwWaBOYNey
	 SPGxPVpyAqKqfNBb6pk/vS3Caok29dXT0Ds7tsTufXVOaeR+/ukOOEYPRGq+skx4VSHn8
	 NgMHTbOPsM1KrBsg22T5hs0h2QB8pWXDkWd57H9nMcA/5PD8y5lL8CfqseiUidcGulPoJ
	 O1eTklU1pu+Y22MddUK+WF/1fGvQSnRR7Fy7nPVPq0Pg0TUxBfnZKDOQHMDlEx+ce7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001418;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wiPsJRupv8fySKRrQjEilZMgZO3pqDMaTz8Xh+msSm8=;
	b=ogtI1GiCf49ob4+X/BMwbgpag0aYZ38JdrKr0XnjbcOr38HpGRkIMaqEUkzgmJBA3fZG
	 ooUjxIHkdjq8SvayXeWBvONWE7uvgvxcJHHqWSvWLPB4pdTzEJEkwx4XsBDEixVYrnzCD
	 LUXct53238EX9Z6BzjSLCE0SYpAiNv5yy1gD42/ZjNGTXDp+/oqM5VNND32ddsB7pfFuB
	 4zK2cyIx/HgbAbCEypVr/+G+5JpgNzIcY1PBYSeWfzWXGG9P8YprXq3x+TyTXftQOlZa1
	 t0GoT72wmen57J+FRLPPrib4ZQx6xryerGUVULqqcAVePGfLqK6zNPcAY/YRwwzyA8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=xwkxusyy3jdw5oyahyknh7dnma.protonmail2 header.b=eTJwZnLC;
	arc=none smtp.remote-ip=109.224.244.27
Received: from mail-24427.protonmail.ch (mail-24427.protonmail.ch [109.224.244.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1495E606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1495E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=xwkxusyy3jdw5oyahyknh7dnma.protonmail2 header.b=eTJwZnLC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=xwkxusyy3jdw5oyahyknh7dnma.protonmail2; t=1797001406;
	x=1797260606; bh=wiPsJRupv8fySKRrQjEilZMgZO3pqDMaTz8Xh+msSm8=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=eTJwZnLCTA2jeKKrAcPNjaAgK9hbUgMnYzxXv3GlBO68TNsFp8fvLaZiB4Hn6iy+u
	 TrMbB72ERt2e47Cx+1egj3ItRuOPSknKG4wK93WNGVDrh9E6h6TNxVkYFbVnN/A54X
	 Vc1q/uCD6APUl+8o3zgf37yvc+BljbcMzQmqVWRPHJlykkZarbywo/P6NK2j9IGzdw
	 FWSGXjmP4zztwB6af6KFyeTMNgZf6G7z06uNj/XUtwcNRA501pcqlt5B7w7awSnQ2n
	 ZHG2W3uzJIFZ3jynmlsCGptcZhD0LJVVgf9jGLJppjN1xTVA4ZweqidbjosK78rgkp
	 7taKWCPExOBGA==
Date: Fri, 11 Dec 2026 15:03:21 +0000
To: "netdev@vger.kernel.org" <netdev@vger.kernel.org>
From: contectforbusiness@proton.me
Cc: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] net: rtl8139: write computed PM-enable value to Config1 in probe
Message-ID: <2AcLHJz8aQBZI5ild682aHouW7h8GyZtB30eT5QjDv-it37NdhwsgakI-4J8Gu6aqCvcTC-8RGMRubriZuWEow6KKqEf-NQXUp6PNvQ0jr0=@proton.me>
Feedback-ID: 147676893:user:proton
X-Pm-Message-ID: 2e58bf75a276dead9a42f0d141b5902d41251035
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

    In rtl8139_init_board(), for chips CH_8139B and later, probe reads
    Config1 into tmp8 and computes the desired value in new_tmp8:
    clear LWAKE on HasLWake chips and set Cfg1_PM_Enable. It then
    compares new_tmp8 against tmp8 and, under Cfg9346 unlock, writes
    Config1 back -- but writes the unchanged tmp8 instead of
    new_tmp8. The computed fixup is therefore a silent no-op:
    Cfg1_PM_Enable is never set and LWAKE is never cleared by this
    path, leaving PCI PM/wake behaviour at whatever firmware left
    behind. The adjacent Config4 fixup correctly writes its
    modified value.
   =20
    Write new_tmp8 to Config1 so the intended PM-enable fixup
    takes effect. No other Config1 write in probe changes: the
    pre-CH_8139B branch already writes its modified tmp8, and the
    only other Config1 write is inside #if 0 in
    rtl8139_check_media().
   =20
    Testing: verified by code inspection against current mainline
    (the write of the unmodified tmp8 under Cfg9346 unlock is dead
    code as written; the adjacent Config4 fixup writes its modified
    value). A guest A/B check was not possible on stock QEMU: its
    rtl8139 model (PCI rev 0x20) is claimed by 8139cp before the
    8139too init path, and its TxConfig HW_REVID matches no
    rtl_chip_info entry, so the CH_8139B-and-later branch
    containing this write is not taken on that model.
    checkpatch --strict: 0 errors; git apply --check clean
    against 36727e33dc6a.
   =20
    No Fixes tag: no introducing commit is identified from the
    available evidence (shallow tree; GitHub commit search for
    new_tmp8/Config1 returned no commits). No syzbot report known.
   =20
    Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>
    ---
    =C2=A0drivers/net/ethernet/realtek/8139too.c | 2 +-
    =C2=A01 file changed, 1 insertion(+), 1 deletion(-)
    diff --git a/drivers/net/ethernet/realtek/8139too.c b/drivers/net/ether=
net/realtek/8139too.c
    index 8241bcf..e641d53 100644
    --- a/drivers/net/ethernet/realtek/8139too.c
    +++ b/drivers/net/ethernet/realtek/8139too.c
    @@ -863,7 +863,7 @@ match:
    =C2=A0=09=09new_tmp8 |=3D Cfg1_PM_Enable;
    =C2=A0=09=09if (new_tmp8 !=3D tmp8) {
    =C2=A0=09=09=09RTL_W8 (Cfg9346, Cfg9346_Unlock);
    -=09=09=09RTL_W8 (Config1, tmp8);
    +=09=09=09RTL_W8 (Config1, new_tmp8);
    =C2=A0=09=09=09RTL_W8 (Cfg9346, Cfg9346_Lock);
    =C2=A0=09=09}
    =C2=A0=09=09if (rtl_chip_info[tp->chipset].flags & HasLWake) {
