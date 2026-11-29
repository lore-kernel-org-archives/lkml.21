Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.187.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795964571;
	b=NCF4VToRkaXAiDmWd2vVT5fV4qPEPIcbtzmGcHp5kAOPfa2AmcdYe61JXawPyBC+JXBg
	 06FJgg/rYdMS7Qz8HQFbxDwiiuquB2cYnkiNaMKV6wZ3rqIwFhyMsYSqydPPrzgt3Lqfv
	 tOI02rrUpW2udbhaWQvRRUtLH102XllC4akKrogoqlYjmszv3VY7s+VrkzhnW7gRsYiJI
	 ymR10yoNXRj/NIEoSjJmp9Wq+HG/fNyBJW6ja8pbd+dN0os0cvZNctsi/gvmyFim/pANR
	 y8OyQUm4EDz9bmX/XA85f+psRvKZJS1jxWX/9AcoSXg2wzTn7aaiPqTG1SCi9A5pmxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795964571;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding:References:X-Mailer;
	bh=DnP2CMsgQxDW1lZnEuFlLbXr6Pf4rMHOWSXtp8eglQE=;
	b=VydXuesJQ6u0wSDdAoeGKmZ4FCRTOFWCpBXNEpdBZD4w094OHAtmlhBiAH8JWHQasZL5
	 Vu8Wilj57RSmB0zYJuYaqqaC0mMZW+APAoKbNluRPNlvqKpIEp+SpSkeDjgEV3wYn3qzR
	 A1oHAI2N0APFbT9ClAVZD8vRwMCQ7ydtZIaY5tLIECLHHY4JJmpW32DzVsV+1rIbP7LK3
	 VX17E5YU7R7+qBvnwWgFtNdT6El4yxYFHw/SvZIVtYBw/cjFuzp6XnBPu7ZeHgEJURo/d
	 O+iD2mfyqf0rg87fXncJCaWbWMfZpHVMrLADjEM0T8TDIZOGO27OaFkWzMZXfnm1QKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=sc14ub71;
	arc=none smtp.remote-ip=66.163.187.146
Received: from sonic316-20.consmr.mail.ne1.yahoo.com (sonic316-20.consmr.mail.ne1.yahoo.com [66.163.187.146])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA15B606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:02:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA15B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=sc14ub71
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795964568; bh=DnP2CMsgQxDW1lZnEuFlLbXr6Pf4rMHOWSXtp8eglQE=; h=Date:To:From:Subject:Content-Type:References:From:Subject:Reply-To:Content-Type; b=sc14ub71aoitpCSDZEOf6V5VlkvzrLPGR5e289tzeCDvmPAvqvkNCgz32rydJbVacbgy8TB/OnDScYzzNE7O4BGNAVD5wyEN4WP9aUKCxPJr2EZgY8LbfylJorUq98YsbUvBBU72HvvcwxFQtl3JU97DmVNm74/a3PynD0Viq1+8aporriLTrp6NyU9EBNrZxD2pJgDnqgy0vBl064b7ahjJJr4+ea7CDMFtQu6q6erlGtVY8sxqEWbo/ZW6TE4Aeb2kPTdzQwED1Ix53oT71ri0eY1Jqi441HxMqtORvyV7saqV25TF04g1YZgOK/zRYw915a0uyPfceJd+3dSJyg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795964568; bh=M2mGpTEDUHKdkD+VA7Gui0xP2gIgM+2MiEJAi8+Rqrp=; h=X-Sonic-MF:Date:To:From:Subject:From:Subject; b=uaRTZPqJeq1B4hHxchBKuxs1YDHKdVs/4HQwWKLMlp0PWURN+FTXq8bU/gj8ApJahlLgNkOcxA7rRGZ/COQ1tCxQu5GW3BMjlJLwTybTV6uPml/chufgWYyBIgHn/WihPCmNIQVVqZVl7bqZsJ5HY36/5k5t6pmEQuYKkgtZVwyTyoQSqgx7J6cXHg7p+fVWpZ2E6aA8ZhZefnRsOtHGGEl46c4fiNbLUV6mLnyBWOYv5b1Gj9PTyHSXQ9xcwXvFf8LVySC+ovRUm7Yb0piHlyHDTGzz0dBFJPVrbQsJNwI13AsYmoGToL5V2oP7D9kj6230D4QPVvzlpfBFeJEAfA==
X-YMail-OSG: bFXtq7MVM1k_1kVCohQi76YDJVxJuOXBGjolxKwVHt1v.vvghKAF6DFIlwuj0OI
 IbgjqRIt2Yyxoq8KvAN_XfiEb5dsNWa6QnIyggR4dX_jIbu.MZnkyDoaKWL7Qp9z2hOwUbyBQXIe
 MLmHpbQ9QMbS8DaiLQbf9qua4zdNCpJ6GBc0tIwZEIxjIZiMwmbMWxjIxWKta0xqn2ZsWn67dULC
 OstSUfTPqfdhuAEzbxR3clcMVD0A87rpd2.eCPppIHBCoj0orxOcSr4fN.Hpgl_h.HPtKlLRD6O3
 eIYVDEh6T1PByoE.xRo2Sg4ufQBt_u8gyvfVXb.Pg9OTcrxspbnKhRrjpY4y.l.gXGysgT0xeN22
 yfCpo4.Le9Bv29eKwOYqJT58ogf.qiHVoZFT.AhZdwzj9oyPqiMkFGCCIy9JRenMA9VebmgDGmw5
 JcQg5BpYuqsLvjyOrllnyWOwmpULJX7i9MG.3fJkYwinYYfO6cbUqQkTsgfsiuFlFRJjRLH2ErMy
 KiyKgcLwlDHEAJCNL7hbbJfsu4iHOvLBF1CWQk33B.plfvYDgLW72cwfTr1U.fmBK3nTxjjBk84v
 sOA8bPyIL4APi9jKmTAHv8zH96CCEpieUHBxK8rPMEXTLFpTY6FgYRL2DfkP87lcpcMTlV25WGKf
 bL1gs8BJOB9Cj044fIMu36oqybJH.SI7KqGx3n41ajgZw2oDNstLQDZZ1iFEMGby9zll7JrHIrK2
 7ZLYxdMF4P4QjBm7gVYq4WtAfwjI6nrjsZ_GW6YY.i_JYF2H3IJ0h.dttdAGWhqs6HVRo3HOvkLL
 K.WMoQFHWJWmEun7V28pd_Vb3WPcXEsKhMunugKEdxLK5grg6RHpagwK8p7hhiLUiXd9evduMakq
 FGHeJt1thLhMy.fBod4066IMNqgtYUA4eQSK5PxKIdhw2g9jSpf.ehmnOXIlFXgURpbOdAwkZLSY
 Kf2s35H1xHr9pgEUSJLUd5xnLYjpRUZ._lBUBNkIUBZUvL5SIn1Hc8.EiB2mjmM2W.z5hUh9lcYH
 dnbIZfBi6uGovkjRkTz3JP8bqJLx91Ltiw7I32u_35wtPlacU2W5Xi8tI6nN7dH_CPON_BvAj9DI
 sSHjc3qXYEOoPA_EO.saPWibTKPQa6BNotvTeA7RK6g5QjxJyYW5qLi4wMEIVzOHBj29W7GbZJ_o
 HvLC2UIeI4cOJyohQ1ULbXQUG29E7b5WYK8KCd39qQhqyaUF8jjvGs9nYKODhLvNOtEcvPkH5Vwq
 6pHPtrAzuKEMK3f.N2Wzn.KhlEmBN0_zTqykpWmvtbcO1Y0JXzIaDjchDJT5U80dA3WeXPSDLZVh
 iKuPNPfE5vGrdvvsBYFQ8SRFOk3PurEPCyL8t0OK2AQDgFoJsfRju4aFv2sCbmC2v8RzWgzauVI9
 SDkhLWfapz4xiYJdW30xo_zon1yxtb_Y.THQYjyISiG50IqSFbLvoCu0tzY7jmrrpO68cVVjEWiv
 b87EMiyEVbusY3dO1pDS19LjF83MSQCmzuTEbmVTEkd.xcMdgsFJAxYRM3DCcSJsT9cuPPOmY_rr
 iA4IgE5ZpiBW7rdAIY5VLC4FBmtgJVia_mcKDhxqFlX98Y11A995EEjQqvTCOztFUfidq8.tpNbG
 Z44BYKiZl_IPvi8hC2J0mEqImSOFmcYbDJu45ubhUNEyaFktESC_lFxbwICnYIC3asZWnKimim6A
 8VJhcuoNK3k1iWVr2Y.vtRWUZ_wsFiiD51mD9LQ28D0.j91wdPXHQ4qpip1sWRz36hUiVCsblstu
 12PIEY2zvli83X3WIMJzYF066PeHWYMnZGR7FQmaIKJZ26GPlV1keKzw7RPbVQnFTVZBv9aar4bq
 sfhasig4RL5stWUpW4ykAQYAbSxzUjgkKFaS1iqaGkFuRGJ.EO3qurwLvLKLYUzdC2zjIpF1tKMW
 O7KQ5C_6fRZfdF53NBKDFudV7.jbWAit3CFKyMzk1nWEE0uyGO.p9Ws7XIDwwpEZmUuCdjvVGHwf
 bnt.CibKad2PYxzC73Wa5feUX44AIN69ztxBDoR9AJgnljNrhn7VTj_2prlO8_9Nz7LRblD04ynp
 4fiOXbZM1OfAC_Nil6cZeJO1chgwuBPw23xZ7phRHLsYc68KEApzP2eKEYQODyiB9ripHrM2ykS.
 pXK2nN.HzvhewKwTx1ph9BQ0Kym0ZqabPHse1maufX33KfbtgG6zH1G.fQhAeaRyE0.v5u8kIjBz
 fvDcx1_2TmgYIWBJMuCdFIeiDzTROyNV6NihmG3GqsNkJm8tctpTNMgvFg3IkBBp1f8fbOAISNmP
 5kU5nofnB_c7v5JDrwtV7sPabFSxP6kIslOBUwHj7KUA-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: fdd35531-41e3-4ac2-b6c6-a294b47fa360
Received: from sonic.gate.mail.ne1.yahoo.com by sonic316.consmr.mail.ne1.yahoo.com with HTTP; Sun, 29 Nov 2026 15:02:48 +0000
Received: by hermes--production-ir2-7c4859dc89-4mhg8 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 7989f9ad4d9396d6897ce6587d91f6a1;
          Sun, 29 Nov 2026 15:02:44 +0000 (UTC)
Message-ID: <aebcc7f6-d5f8-4157-b63a-e2e707d9859b@yahoo.com>
Date: Sun, 29 Nov 2026 16:02:41 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: pl
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Subject: [PATCH net-next v16 00/15] net: dsa: realtek: rtl8365mb: add support
 for RTL8367S-VB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
References: <aebcc7f6-d5f8-4157-b63a-e2e707d9859b.ref@yahoo.com>
X-Mailer: WebService/1.1.27100 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

This series adds support for the RTL8367S-VB (chip ID 0x6642) to the
rtl8365mb driver. The chip belongs to a new "family D" that differs from
the existing family C in its VLAN and L2 table layouts, speed/RGMII
configuration, SerDes (SDS13) and untagged PCP handling.

Patch 1 documents the chip in the devicetree binding.
Patch 2 adds the chip family infrastructure, with the per-family data
(init jam table, with the common jam table folded into family C) in
struct rtl8365mb_family_info (no functional change).
Patch 3 moves the external interface force-mode configuration behind
the family info (no functional change).
Patches 4-5 add the port speed and RGMII mode configuration for family D.
Patch 5 also programs the EXT1 RGMII pin drive and slew controls
explicitly, using the DN=7 and DP=5 values prescribed by the RTL8367D
port API, instead of relying on the family C initialization table.
Patch 6 moves the VLAN 4k table accessors behind the family info (no
functional change).
Patch 7 adds the VLAN 4k table access (dynamically selecting the IVL
learning mode from the filtering state of the user ports for family D
only).
Patch 8 refactors the PVID handling behind the family info (no functional
change).
Patch 9 adds the raw-VID PVID handling for family D.
Patch 10 adds SDS13 PCS support.
Patch 11 refactors the family C L2 MAC handling by introducing shared
pack/unpack helpers and reaching the family C serializers through
function pointers in the family info (no functional change).
Patch 12 makes the L2 (FDB/MDB) table access work on family D, which
has a 5-word entry layout, narrower table access fields and no EFID,
where a VLAN-unaware bridge (VID 0) is isolated in FID 1 using
port-based FID, and where LUT hits outside the ingress isolation mask
fall back to flooding within the isolation mask (0x0A10 bit 0) with
each port included in its own mask.
Patch 13 refactors the QoS priority handling: the conversion between
the traffic types of the shared QoS layer and the chip's priorities, and
the programming of the PCP of untagged frames, move behind hooks in the
family info (no functional change).
Patch 14 numbers the internal priorities like PCP values on family D, as
the vendor API does, so that with the default priority untagged frames
keep PCP 0 and the PCP, DSCP and port priority tables stay consistent
with the traffic type numbering of the shared QoS layer. Family D has no
separate untagged-PCP register (0x0851-0x0852), and its PVID registers
contain only the VID.
Consequently, PCP trust requests are rejected with -EOPNOTSUPP on
family D, because untagged frames could not be assigned the requested
PCP before 802.1Q priority classification. Port-based default priority
and DSCP trust remain supported.
Patch 15 adds the RTL8367S-VB chip table entry. It comes last, so that
no intermediate commit exposes a family D chip with incomplete
handling and the series stays bisectable.

Family C's functional behaviour is unchanged. The L2 table access and
FDB/MDB code is shared; the family D handling is selected at runtime
through the family info and rtl8365mb_is_d() (patch 12), and the QoS
handling through family info hooks only (patches 13 and 14). The
RTL8367S-VB exposes seven ports, numbered 0-4, 6 and 7, as described by
port_mask in its chip info (patch 15). On family D, FDB/MDB offload is
available, but there is no per-bridge EFID.
Instead, port-based FID (FID 1) isolates the offloaded VLAN-unaware
bridge from standalone and software-bridged ports in FID 0, 0x0A10 bit 0
(with self-bits in the port isolation masks) ensures tagged frames on
standalone ports matching an IVL bridge VLAN flood to the CPU instead of
dropping. max_num_bridges = 1 limits this switch to allocating one new
bridge number. A bridge that already has a number allocated by another
switch may also be offloaded here; VLAN-unaware bridges in that case
share FID 1, a known limitation. Conversely, if bridge number 1 is already
held elsewhere, a new local bridge remains software-forwarded. Bridges
that DSA cannot offload are isolated by the port isolation masks (patch 12).

Tested on a TP-Link Archer AX55 v1 (RTL8367S-VB, CPU port 6 over
HSGMII (2500base-x) to an IPQ5018, with the UNIPHY mode sequence run
at GMAC probe) with bridge VLAN filtering and per-port PVIDs, and in
a reboot loop (16 boots, none broken, with traffic through the CPU
port and no FCS or symbol errors), by Oleg Gavrilov.

Tested on family D by Gustavo Foletto Mora on a TP-Link EX511 v2
(RTL8367S-VB, CPU port 6 over 1G SGMII to an IPQ5018) on a live network,
with a VLAN-aware bridge (tagged trunk with VIDs 10-40, access ports on
VIDs 10 and 20) and a VLAN-unaware one: VLAN table and PVIDs, tagged and
untagged traffic through the CPU port, VLAN isolation, FDB and MDB
entries, VLAN add/delete churn, moving a port to a second bridge,
traffic in the switch and through the CPU port, a conduit down/up and
reboots, with no FCS, symbol, drop, fragment or jabber errors on the
checked ports. A further run of 66 tests passed without failures, with
the same results as before, and the SerDes CPU port came up at 1G as
before.

Gustavo Foletto Mora tested the L2/LUT handling with port-based FID
isolation (register readback across live vlan_filtering toggles and
bridge leave, unicast between standalone ports through a VLAN-unaware
bridge) and the lookup-hit isolation fallback (0x0A10) with self-port
isolation masks.

Gustavo Foletto Mora also tested the family D init without the jam
table: 20 of the 26 jam registers read differently than on an image
that still writes it, and everything passes the same. Reading back right
after each VLAN filtering toggle showed no learned rows left under the
old key (lan2:0 after off, lan2:100 after on).

Jumbo frames also passed at 1G on the EX511 v2 with the MTU at 8992, the
largest that its conduit accepts. 0x088C reads 0x2336 (9014) while 0x0883
(0) and 0x088D stay unchanged, and ping -s 8964 passed 20/20 between
standalone ports, with VID 100 and through a VLAN-unaware bridge, with no
drops in the counters. 0x03FA reads 0x0007 right after boot without the
jam table.

Tested on family D by tutzulyk on a TP-Link Archer AX53 v1 (RTL8367S-VB,
CPU port 6 over HSGMII to an IPQ5018) with a bridge (br-lan, with a
VLAN 99 interface on top) over LAN ports 1 and 4, with several gigabytes
of traffic through the CPU port and no RX/TX errors on the checked ports.

Regression-tested on family C by Stanislaw Pal on a TP-Link Archer AX55
v1 (RTL8367S, CPU port 6 over a 2500base-x fixed link to an IPQ5018),
on a tree that also carries an 802.1Q-based tagger for this switch:
three boots (after sysupgrade, a reboot and a cold start), a further run
of 23 boots (20 reboots, 3 power cycles, none broken, with the UNIPHY
mode sequence run at GMAC probe), and traffic between a LAN client and
an 802.11s mesh in both directions, with no FCS errors, drops or driver
warnings. Family D paths are not exercised on that chip.

Not covered: the family D RGMII path on hardware, real Wi-Fi stations,
flow control on the family D SerDes port, DCB DSCP trust on family D and
the rejection of PCP trust on family D (the tested images have no
CONFIG_DCB), which is intentional because the chip cannot assign a
configurable PCP to untagged ingress frames. The error paths in 7/15 and
12/15 were not exercised either. The QoS refactor in 13/15 was retested
on family D; the family C path has not been retested on hardware.

Throughput above 1 Gbps on the family D SerDes port was not tested; the
HSGMII link was only verified to come up and carry traffic.

A cold boot without prior firmware/bootloader SerDes initialization has
not been tested on family D.

Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
---
v16:
  - 7/15: rewrite the commit message: merge the paragraphs on the
    switch-wide IVL policy, say that port-based FID comes with the L2
    patch, and word the LUT flush so that it does not depend on what the
    chip does on its own; no code change, Tested-by tag kept
  - 10/15: mention in the kernel-doc of sds_supported and in the comment
    above rtl8365mb_sds_probe_option() that family D requires an SGMII or
    HSGMII external interface in the chip metadata; no code change
  - 14/15: say in the commit message what the reporter confirmed on
    hardware (baseline QoS, no CONFIG_DCB) and that neither the rejection
    of PCP trust nor DSCP trust was exercised; log a dev_err() message in
    rtl8365mb_qos_set_apptrust() when rejecting PCP apptrust on chips
    without qos_set_untag_pcp, so users get feedback in dmesg without
    complicating the shared selector-order check in rtl83xx-qos.c; keep
    the Tested-by tag dropped, as the new dev_err() path cannot be tested
    without CONFIG_DCB
  - 15/15: explain in the commit message why jam_table is left unset
    on family D: the vendor RTL8367D API does not write an init jam
    table (dal_rtl8367d_switch_init() writes nothing) and several jam
    addresses are other registers on family D; merge the paragraphs
    describing the ports and the jam table; say in the comment above
    rtl8365mb_sds_raise_rate_limits() and in the commit message that
    LINE_RATE_HSG_H (0x03FA) is not written on family D, as in the vendor
    RTL8367D API; Gustavo Foletto Mora's Tested-by tag kept after
    retesting without the jam; reword the comment on the max packet length
    registers (0x088C, selected through 0x0883; 0x088D unused), note that
    0x1200 and 0x0884 do not set the maximum frame length on family D, and
    add the jumbo frame results and state that throughput above 1 Gbps was
    not tested
  - 12/15: drop the reference to the jam table from a comment, as family
    D does not write it; no code change, Tested-by tag kept
  - cover letter: state what the EX511 v2 tests did not cover (error
    paths in 7/15 and 12/15, PCP trust rejection and throughput above
    1 Gbps) and add their results

v15: https://lore.kernel.org/netdev/790b9ea4-09d9-4a57-a393-cf10d58ed8cf@yahoo.com/
  - 2/15: fold rtl8365mb_init_jam_common into the family C init jam
    table (renamed to rtl8365mb_c_init_jam) and drop the separate common
    jam loop from rtl8365mb_switch_init(), as family D does not use these
    writes; no functional change, tags kept
  - 5/15: program the family D EXT1 RGMII pad controls explicitly;
    set the RG1 DN and DP fields to 7 and 5 respectively, as prescribed
    by the RTL8367D port API, while preserving unrelated register fields;
    drop the Reviewed-by tag because the RGMII setup changed
  - 7/15: capitalize VLAN in the subject; flush dynamic LUT entries
    after a successful switch-wide IVL_EN change; clarify why VLAN
    filtering remains per-port rather than advertising
    vlan_filtering_is_global; document that the IVL policy is
    switch-wide and the resulting limitation for a VLAN-aware and a
    VLAN-unaware bridge sharing the switch; Gustavo Foletto Mora's
    Tested-by tag kept after retesting; make the IVL/SVL comment reflect
    that the family D static L2 helpers are introduced later in the
    series
  - 9/15: list the family D PVID reset helper and its family-info callback
    in the commit message
  - 10/15: require an SGMII or HSGMII external interface in the chip
    metadata before enabling the family D SerDes path and its port 6
    rate-limit setup (no change for RTL8367S-VB); note in the commit
    message that the port 6 rate-limiter register addresses and field
    masks have been verified against the vendor RTL8367D API, and in the
    code that SDS_MISC shares its address with family C; drop Reviewed-by
    and unretested Tested-by tags as rtl8365mb_sds_probe_option()
    changed, Gustavo Foletto Mora's Tested-by kept after retesting
  - 12/15 and cover letter: clarify that max_num_bridges limits new bridge
    number allocation, while a bridge already numbered by another switch
    may also be offloaded and share FID 1 on VLAN-unaware ports; Gustavo
    Foletto Mora's Tested-by tag kept after retesting; state explicitly
    that a new local bridge stays software-forwarded if bridge number 1
    is already held elsewhere
  - 13/15: add kernel-doc for the complete rtl8365mb_family_info; call the
    priority-to-queue table index hw_prio consistently in its comments,
    macro and helper; reword the qmap/file comments in rtl8365mb_qos.[ch]
    so that they match the hw_prio indexing; drop the unused hw_prio
    parameter from qos_set_untag_pcp; Gustavo Foletto Mora's Tested-by
    tag kept after retesting
  - 14/15: reject PCP trust on family D because its PVID registers hold
    only the VID and the chip cannot assign a configurable PCP to
    untagged ingress frames; keep port-based default priority and DSCP
    trust supported; make qos_set_untag_pcp an optional family capability
    and use its absence to reject PCP trust without a direct family check;
    clarify the qos_set_port_prio callback contract and the family-specific
    QoS register comments; drop the Tested-by tag because the DCB
    behaviour changed
  - 15/15: leave jam_table unset (NULL) in rtl8365mb_family_d so the
    family C init jam sequence is not run on family D, and update the
    commit message accordingly
  - cover letter: document the untested family D RGMII path, distinguish
    rejected PCP trust from untested DSCP trust, and note that the
    SerDes tests have not isolated possible firmware/bootloader
    initialization

v14: https://lore.kernel.org/netdev/874b29a3-f47f-4bf2-a0f6-2f9fea712f4c@yahoo.com/
  - 4/15: drop the unused extint variable in
    rtl8365mb_d_ext_config_forcemode(); no functional change, tags kept
  - 7/15: restore the entry whose write failed too when rolling back the
    IVL_EN rewrite in rtl8365mb_d_vlan_4k_set_ivl(), as the write may
    have reached the chip before the error was reported; correct the
    comment on vlan_4k_used (rtl8365mb family D only) (Sashiko)
  - 10/15: say in the commit message that the port 6 rate limiter
    registers were not compared with the vendor RTL8367D API and that
    flow control on the family D SerDes port was not tested (Sashiko)
  - 12/15: in rtl8365mb_port_vlan_filtering(), write PBFIDEN before PBFID
    when VLAN filtering is enabled on a bridged port (PBFID first
    otherwise), as rtl8365mb_port_set_efid() does, so that a port is not
    left learning in FID 0 with port-based FID enabled (Sashiko); note
    that bridges already assigned a number from another switch share
    FID 1; drop the else after return in rtl8365mb_port_set_efid() and
    note in the comments of the family D L2 serializers that an entry
    with IVL=0 and FID 0 is written back with FID 1 (no functional
    change)
  - 13/15 (new): refactor the QoS priority handling behind
    rtl8365mb_family_info hooks (qos_iprio_to_hw, qos_hw_to_iprio,
    qos_set_untag_pcp) instead of rtl8365mb_is_d() checks in
    rtl8365mb_qos.c, like VLAN, PVID and L2; no functional change
    (Oleksij Rempel)
  - 14/15: add the family D implementations of the QoS hooks; say in the
    commit message that DCB priority trust with a non-zero default
    priority was not tested on family D (Sashiko)
  - 15/15: say in the commit message that the common init jam table is
    also applied to family D without comparison with the vendor RTL8367D
    initialization (Sashiko); wire up the family D QoS hooks in
    rtl8365mb_family_d

v13: https://lore.kernel.org/netdev/3f1826f8-3096-40dd-a278-c70fce4852c8@yahoo.com/
  - 7/14: write IVL_EN cleared when a 4K entry loses its last member, so
    that an emptied entry is not left in IVL (Sashiko); move the IVL_EN
    rewrite into rtl8365mb_d_vlan_4k_set_ivl(), which 12/14 also uses on
    its error path; Tested-by from Gustavo Foletto Mora kept after
    retesting the changed scan and empty-entry paths
  - 12/14: comment on the shared vid/fid storage in
    rtl8365mb_d_l2_data_to_mc(); unlike the v12 attempt that took FID 1
    from VLAN 4k entries (which failed for bridges without a PVID),
    isolate the offloaded VLAN-unaware bridge from standalone ports using
    family D's per-port PBFID registers (0x07AC / 0x07AD + port, assigning
    FID 1 to VLAN-unaware bridge ports and serializing VID 0 entries with
    FID 1), keeping standalone ports in FID 0; set 0x0A10 bit 0 and
    include each port in its own isolation mask on family D so tagged
    frames on standalone ports matching an IVL bridge VLAN reach the CPU
    instead of dropping; if programming the port-based FID fails in
    rtl8365mb_port_vlan_filtering(), restore IVL_EN through
    rtl8365mb_d_vlan_4k_set_ivl(); drop the Tested-by tags of Stanislaw
    Pal and Oleg Gavrilov on 12/14 as the L2/bridge FID path changed;
    Tested-by from Gustavo Foletto Mora kept after retesting
  - 13/14 (new): number family D internal priorities like PCP values, as
    the vendor API does, converting from traffic types at the register
    boundary, so untagged frames keep PCP 0 (reported and tested by
    Gustavo Foletto Mora)
  - 14/14: patch text is unchanged, but chip behavior changed through
    12/14 and 13/14; Gustavo reconfirmed his tag on the full series;
    Linus, Oleg, please reconfirm yours

v12: https://lore.kernel.org/netdev/bc42ae96-dc7e-4b6e-b9cc-64cde5dc51ce@yahoo.com/
  - rebased on the current net-next, which describes the available ports
    with port_mask in struct rtl8365mb_chip_info
  - 2/13, 3/13: drop num_ports from struct rtl8365mb_family_info and
    the num_ports use in rtl8365mb_detect(), as the ports are now
    described by port_mask; reword the commit message
  - 7/13: track the active 4K VLAN entries in a vlan_4k_used bitmap, so
    rtl8365mb_d_vlan_4k_refresh_ivl() visits only the entries in use
    instead of all 4094 VIDs (about 5 s per vlan_filtering toggle before,
    20-30 ms with the bitmap, measured by Gustavo Foletto Mora); if
    rewriting IVL_EN fails midway, restore the entries already rewritten
    (best effort); the Reviewed-by and Tested-by tags stay dropped, as
    the update code changed; entries that were already in the table
    before the driver loaded are not visited
  - 8/13: reword the comment on the family C PVID reset: family C is left
    as it was before family D support, its PVID registers are not
    touched at setup
  - 9/13: add the missing kernel-doc markers and parameter descriptions
    to rtl8365mb_d_vlan_port_get_pvid(), rtl8365mb_d_vlan_pvid_port_set()
    and rtl8365mb_d_vlan_pvid_port_clear(); reword the comment in
    rtl8365mb_vlan_setup(), as the PVID is only reset where the chip
    needs it
  - 10/13: clarify the comment on RTL8365MB_BYPASS_LINE_RATE_REG for
    family D (port 5 is not an external port on the RTL8367S-VB), and
    state in the commit message that the register layout is the same as
    in the vendor RTL8367D API
  - 12/13: fix the max_num_bridges comment and commit message (a bridge
    that already has a number from another switch can still be offloaded
    here), mention static multicast entries in the FID 0 paragraph, and
    explain why a per-bridge FID from the VLAN 4k entries does not help.
    Giving the offloaded bridge its own FID (FID 1) was tried and
    dropped: it only works for bridges whose ports have a PVID, i.e. a
    VLAN 4k entry carrying the FID. A bridge without VLANs (the default
    br-lan) is classified into FID 0, so the static entries written with
    FID 1 no longer match what it learns, and with fdb_isolation the
    standalone ports' host entries in FID 0 shadow its traffic. FID 0
    stays shared as described in the commit message, which is a known
    limitation of the chip without EFID
  - 13/13: describe the ports of the RTL8367S-VB with .port_mask instead
    of a family D port count and set .num_tx_queues, as required after
    the rebase; reword the commit message, which now says that the init
    jam table is the RTL8367C one and has not been compared with the
    vendor RTL8367D initialization; num_tx_queues is 8 as for the other
    chips and has not been checked against the family D vendor code

v11: https://lore.kernel.org/netdev/cf3fd237-2290-4002-8de0-ea4100ef0f85@yahoo.com/
  - 7/13: add rtl8365mb_d_vlan_4k_refresh_ivl() to update IVL_EN across
    active 4K VLAN entries when a vlan_filtering change flips the
    switch-wide filtering state; drop Reviewed-by and Tested-by tags as
    this adds a new scan path
  - 8/13 (new): move the PVID get/reset/set/clear helpers behind struct
    rtl8365mb_family_info, the existing code becoming the family C
    implementation; no functional change (Luiz)
  - 9/13: add the family D PVID get/reset/set/clear implementations and
    call vlan_port_reset_pvid() through struct rtl8365mb_family_info
    instead of using an rtl8365mb_is_d() check; drop Reviewed-by and
    Tested-by tags as the PVID path was reworked
  - 10/13: note in a comment that the DW8051 reset/enable bits in
    CHIP_RESET and MISC_CFG0 are identical on family D in the vendor SDK
  - 12/13: clarify in the comment on max_num_bridges = 1 that DSA
    allocates bridge numbers system-wide
  - 13/13: wire up the family D PVID callbacks in rtl8365mb_family_d,
    make rtl8365mb_d_ext_config_forcemode() static and drop its
    declaration from rtl8365mb.h
  - Added a test report from tutzulyk on family D (RTL8367S-VB); no
    Tested-by tag, as no real name and e-mail were provided
  - Added a new family C regression run from Stanislaw Pal (Archer AX55
    v1, RTL8367S): 23 boots, none broken
  - Added Tested-by from Oleg Gavrilov on 2-4, 6 and 10-13 (family D,
    Archer AX55 v1, RTL8367S-VB, 2500base-x): 16 of 16 good boots
  - Dropped Tested-by from Stanislaw Pal on 3 and 6, as these patches
    were added after his test

v10: https://lore.kernel.org/netdev/d9da17af-f49e-4878-a8dd-59a8919e6930@yahoo.com/
  - 8/11 of v9 (SerDes re-latch): dropped. Johan Alvarado traced the
    symptom to the SoC side: the bootloader hands the UNIPHY over in SGMII
    and the out-of-tree qca-uniphy PCS programs SGMII+ only from
    pcs_config() at the first open of the conduit, about two seconds after
    the switch brought its SerDes up in HSGMII at DSA setup, so the switch
    receiver trains against the wrong line rate. Running the UNIPHY mode
    sequence at GMAC probe, before the switch probes, fixes it with no
    change in rtl8365mb (0 of 32 broken boots, versus 18 of 51). As neither
    dwmac-ipq5018 nor pcs-qca-uniphy is in mainline, the workqueue, the
    extra locks and the reboot notifier are not needed in this driver
    (Johan, Alvin)
  - 2/12: say "family-specific" in the comment on the init jam table
  - 3/12 (new): move ext_config_forcemode() behind struct
    rtl8365mb_family_info, the existing code becoming the family C
    implementation; no functional change (Alvin)
  - 4/12: only add the family D force-mode implementation, instead of
    is_d() branches in the shared code; no functional change; say in the
    commit message why the function is not static until the last patch
  - 5/12: log an error instead of a warning when RGMII is not available
    on port 7, and say in the commit message that port 7 then has no
    supported interface
  - 6/12 (new): move the VLAN 4k table accessors behind struct
    rtl8365mb_family_info, the existing code becoming the family C
    implementation; no functional change (Alvin)
  - 7/12: only add the family D VLAN 4k accessors, instead of is_d()
    branches in the shared code; on family D enable IVL while any user
    port has VLAN filtering enabled, independent of the port being
    configured (so the CPU port cannot reset it); document that IVL_EN
    (bit 3, versus bit 14 on family C) is refreshed on the next
    port_vlan_add/del of the VID, not on a vlan_filtering change; say in
    the commit message why the accessors are not static until the last
    patch
  - 9/12: do not advertise 10 and 100 Mbit/s on the family D SerDes port,
    as no SerDes rate is programmed for them
  - 11/12: do not delete a dynamic unicast entry on family D; correct the
    commit message about standalone ports (DSA programs no entries for
    them without fdb_isolation) and describe that FID 0 is shared; name
    the vendor function that writes the LUT aging value
    (dal_rtl8367d_l2_init); say in the commit message why the family D
    functions are not static until the last patch
  - 2/12 and 12/12: restored Reviewed-by from Linus, reconfirmed on the
    list after v9

v9: https://lore.kernel.org/netdev/9b73858d-fc09-4988-8bab-fd7b88db9412@yahoo.com/
  - 2/11: add struct rtl8365mb_family_info holding per-family data
    (port count, init jam table); use num_ports from it in
    rtl8365mb_detect(); rename the port count constant to
    RTL8365MB_C_MAX_NUM_PORTS (Alvin)
  - 3/11: drop the FORCE_SPEED_WIDTH macro and add a mask for the most
    significant speed bit (Alvin)
  - 5/11: restructure the family D checks when unpacking the untag
    field; no functional change
  - 7/11: update the kernel-doc of sds_supported and the commit message
    for family D always setting it; note in a comment that the register
    and field names follow the vendor API
  - 8/11:
    - use explicit mutex_lock()/mutex_unlock() instead of
      guard(mutex); no functional change
    - arm the re-latch only for 2500base-x on a CPU port, and say
      so in the commit message; ignore conduit state changes of other
      switches in the tree
  - 9/11: reach the family C L2 serialisers and entry size through
    function pointers in the family info (Alvin)
  - 10/11:
    - add the family D L2 serialisers to the family info, drop
      RTL8365MB_D_L2_MAX_PORT and the port checks, as the core never
      passes a port above num_ports - 1 (Alvin)
    - use an SVL key (IVL=0, FID=0) for VID 0, so static unicast
      and multicast entries match the learned ones in a VLAN-unaware
      bridge; they were written with IVL set and never replaced the
      learned entries (reported and tested by Gustavo Foletto Mora)
    - offload only one bridge on family D (max_num_bridges = 1),
      as the LUT cannot tell bridges apart without EFID; further bridges
      fall back to software forwarding
    - do not delete a unicast entry on family D if the entry
      found belongs to another port; update the l2_lock and EFID
      comments; note that the LUT aging value is undocumented
  - 11/11: describe the available RTL8367S-VB ports in its family info
    instead of a family check in rtl8365mb_detect(); mention the L2/LUT
    and table access differences in the family D overview comment
  - Dropped the Reviewed-by tags of Linus and Luiz from 2/11 and the
    one of Linus from 11/11, as these patches changed substantially.
    Linus, Luiz, could you please take another look? Tags on the other
    patches are unchanged.
  - Added Tested-by tags: Gustavo Foletto Mora on 2, 3, 5, 6, 7, 9, 10,
    11 and Stanislaw Pal on 2, 3, 7, 8, 9, 10

v8: https://lore.kernel.org/netdev/08611959-c555-46d9-8e7e-20b85d0c4056@yahoo.com/
  - 2/11: declare the rtl8365mb_is_d() helper as a global inline function
    in the new header
  - 9/10: split into two patches to improve structure and address reviewer
    comments:
    - 9/11 (new): introduce shared MAC pack/unpack helpers and refactor
      family C serializers without functional changes
    - 10/11: drop the confusing _any() suffixes in favor of clean
      symmetric dispatchers, switch to the global rtl8365mb_is_d() helper,
      and fix the memset size in family D serializers

v7: https://lore.kernel.org/netdev/3bf4dd70-9771-497b-8c27-e925e0ef81eb@yahoo.com/
  - 3/10, 6/10: note that the family D path is unreachable until the last
    patch
  - 4/10: program EXT_TXC_DLY, the pin mux and the SerDes 1 disable
    before selecting RGMII; warn when RGMII is disabled because MAC4 owns
    EXT1
  - 8/10: act only on the conduit of the CPU port that carries the
    SerDes; queue the work with schedule_delayed_work() and rename the
    devres action to rtl8365mb_sds_relatch_disable()
  - 9/10: new, make L2/LUT access work on family D (5-word entries,
    narrower table access fields, LUT init, no FDB isolation)
  - 10/10: update the NET_DSA_REALTEK_RTL8365MB help text

v6: https://lore.kernel.org/netdev/5a4715dd-89e0-4868-9ffb-c8fb73b18d04@yahoo.com/
  - 4/9: do not advertise RGMII for port 7 when MAC4 owns EXT1, instead
    of returning -EBUSY from mac_config(), which phylink ignores
  - 5/9: take IVL_EN from vlan4k->ivl_en and leave SVLAN_CHK_IVL_SVL at
    0, as the vendor API does
  - 7/9: pcs_get_state(): keep phylink's speed and duplex for SGMII and
    never report the link up with an unknown speed
  - 8/9: start the re-latch work when the conduit comes up and stop it
    when it goes down (.conduit_state_change); serialize it against
    pcs_config() with sds_cfg_lock; disable it for good on shutdown and
    unbind

v5: https://lore.kernel.org/netdev/aa5fa12c-e43e-4e5e-9f77-c6eaf477abc4@yahoo.com/
  - 1/9: fix the subject
  - 4/9: refuse RGMII on EXT1 with -EBUSY when it is owned by MAC4,
    before touching any EXT1 register
  - 5/9: drop the unverified rationale for forcing SVLAN_CHK_IVL_SVL, say
    that the vendor API leaves it at 0, and note that the family D paths
    are not reachable until the last patch
  - 6/9: init prev_accepted_frame to avoid a maybe-uninitialized warning
  - 7/9: comment the write of the whole RX disable field, as in the vendor
    sequence; fix two comments that still credit pcs_link_up() on family D
  - 8/9: cancel the re-latch work from a reboot notifier instead of
    checking the driver data; fix the RESTORE_TRIES comment and do not
    sleep after the last failed restore attempt
  - 9/9: fix the description of the external interface indices. The v4
    changelog said that only HSGMII is exposed; that was wrong, SGMII is
    still exposed

v4: https://lore.kernel.org/netdev/38872e6f-1264-4a93-9f81-8212173e909d@yahoo.com/
  - 1/9: reword the commit message (support is added by the series)
  - 3/9: document the per-port force enable register
  - 5/9: document both forced IVL bits, update stale comments
  - 6/9: clear the family D PVID registers at setup
  - 7/9: do not override the forced SGMII speed in pcs_get_state(),
    update stale comments, note that the patch is preparatory
  - 8/9: remember a failed restore and retry it first; stop the work
    after shutdown (driver data cleared)
  - 9/9: expose HSGMII only on the SerDes port, update the SerDes
    interface comment

v3: https://lore.kernel.org/netdev/e84d76ee-03df-49b0-8c9a-b289dfae8728@yahoo.com/
  - add a dt-bindings patch (1/9): RTL8367S-VB listed under
    realtek,rtl8365mb
  - add chip family infrastructure as its own patch (2/9), no
    functional change
  - squash the family D PVID getter and the PVID set/clear patches
    into one (6/9), so the read and write paths use the same register
    layout at every point of the series
  - add the RTL8367S-VB chip table entry last (9/9), after the family
    D speed, RGMII, VLAN and PCS support, so no intermediate commit
    can reach the chip with incomplete handling (reported by the
    automated review)
  - 6/9: fix the commit message (port p's write lands in port p >> 1)
    and update the stale kernel-doc and file comments
  - 8/9: start the re-latch work only for 2500base-x, cancel it from
    .pcs_disable, from pcs_config() and via a devres action; retry the
    SDS_MISC restore and come back soon if it fails; rewrite the
    commit message to match the code (reported by the automated
    review)
  - 9/9: document family D in the file header comment and in the
    learn limit comment (limit confirmed against the Realtek vendor
    API)

v2: https://lore.kernel.org/netdev/28382f3f-03c1-4606-9b11-86f118abeafe@yahoo.com/
  - 2/8: mask r_speed to the width of the FORCE_SPEED field before passing
    it to FIELD_PREP(), so that the family D 2500M value (5) cannot trip
    the compile-time range check; bit 2 still goes to FORCE_SPEED2
    (reported by the automated review).
  - 4/8: the commit message now explains why EXT_TXC_DLY[5:3] is cleared
    for RGMII on EXT1: the vendor RGMII setup does it, and the init jam
    table leaves the field at 2, which would add an extra TX delay on top
    of tx-internal-delay-ps. Add a comment describing the EXT_TXC_DLY
    layout (Andrew Lunn's review).
  - 8/8: document the new struct rtl8365mb members in the kernel-doc
    comment (sds_lock, sds_relatch, sds_relatch_count,
    sds_misc_target_val), which fixes the kernel-doc warnings.
  - 1/8, 3/8, 5/8, 6/8, 7/8: no changes.

v1: https://lore.kernel.org/netdev/84fc7483-b22d-45ea-a3b8-3285dc357265@yahoo.com/

Mieczyslaw Nalewaj (15):
  dt-bindings: net: dsa: realtek: add RTL8367S-VB
  net: dsa: realtek: rtl8365mb: add chip family infrastructure
  net: dsa: realtek: rtl8365mb: refactor forcemode handling
  net: dsa: realtek: rtl8365mb: set speed for family D
  net: dsa: realtek: rtl8365mb: set RGMII mode for family D
  net: dsa: realtek: rtl8365mb: refactor VLAN 4k handling
  net: dsa: realtek: rtl8365mb: set and get VLAN 4k for family D
  net: dsa: realtek: rtl8365mb: refactor PVID handling
  net: dsa: realtek: rtl8365mb: use raw VID for PVID on family D
  net: dsa: realtek: rtl8365mb: add family D SDS13 PCS support
  net: dsa: realtek: rtl8365mb: refactor L2 MAC handling
  net: dsa: realtek: rtl8365mb: make L2/LUT access work on family D
  net: dsa: realtek: rtl8365mb: refactor QoS priority handling
  net: dsa: realtek: rtl8365mb: use PCP numbering on family D
  net: dsa: realtek: rtl8365mb: add support for RTL8367S-VB

 .../devicetree/bindings/net/dsa/realtek.yaml  |   2 +-
 drivers/net/dsa/realtek/Kconfig               |   3 +-
 drivers/net/dsa/realtek/realtek.h             |  19 +-
 drivers/net/dsa/realtek/rtl8365mb.h           |  79 ++
 drivers/net/dsa/realtek/rtl8365mb_l2.c        | 269 ++++--
 drivers/net/dsa/realtek/rtl8365mb_l2.h        |  21 +
 drivers/net/dsa/realtek/rtl8365mb_main.c      | 909 +++++++++++++++---
 drivers/net/dsa/realtek/rtl8365mb_qos.c       | 163 +++-
 drivers/net/dsa/realtek/rtl8365mb_qos.h       |  10 +-
 drivers/net/dsa/realtek/rtl8365mb_table.c     |  44 +-
 drivers/net/dsa/realtek/rtl8365mb_vlan.c      | 517 +++++++++-
 drivers/net/dsa/realtek/rtl8365mb_vlan.h      |  28 +
 drivers/net/dsa/realtek/rtl83xx.c             |   5 +-
 13 files changed, 1798 insertions(+), 271 deletions(-)
 create mode 100644 drivers/net/dsa/realtek/rtl8365mb.h

-- 
2.53.0

