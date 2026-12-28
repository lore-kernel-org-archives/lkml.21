Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.238.176.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457039;
	b=E0z4h7YrkbMeerZjwhMca30cXsUzk0ij5khWqDeUOqJcOBVoWXZzdSVxJjCLTKvZmHEc
	 DgOZIFai3e29hAv4/lgNRkatyUlf/JLfbq+Dd7yNGyZCwbU/ZLmfz1D2RHw2YGF0fOH/z
	 VLl2uqJIdKudXONpuwtSnQUMUUAeGPfsX3x2gioVZFpbMURlaYHmxJKlfYwVg++84lm+6
	 fxDqbZSyNStLN4OEmr1fRozRNS+D/Lq+E1HEV7gaX8qMfXi50RhjB+FykP5rDShHnvcJ8
	 zAaHs3B9QDw5Ivix37c/zP0fxU0Vd7RNWkzOr6m8pVaxyf0EVdfwhOFuMy8VPIxQoow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457039;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:Subject:Date:Message-ID:To:Cc:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:References:
	 X-Mailer;
	bh=0fOJXRJiKC5KPUScLn0jUck3ze7P187VAVF7v5gDXWo=;
	b=3eNKx0LeHPOLeMOyhjXHqFKfYvjOqOljNZTuzt1FI4mV6fQ/3iXnI2djvLKG1axCjBKS
	 pQxKLRb4eQW0yEBWfv4Ltndv0GdCKx7hGSna7CoZ9xAGOoulJ3KFYYShSDVfRS8ri7Cen
	 rN/490jqS+m9xZ/+61np8q422Fs/VIvhIlhm1HgoHjaYt0KB94nI43xi7lgJx8Sf8mtpG
	 hARDBkwTLS3FqzAx431aYwEKpNeTE6ffc/tFNClzd7iCHwYbB+EiGof7I/ytCBIaCjwpa
	 qyc2hNCiOj28Qu/OU8J6VHX3ViiyV3LZx6aAXb0dpv6ARWjuyHlqTO6tPa9MXRbU6tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.fr;
	spf=pass smtp.mailfrom=yahoo.fr;
	dkim=pass header.d=yahoo.fr header.i=@yahoo.fr header.a=rsa-sha256 header.s=s2048 header.b=eX+1niVY;
	arc=none smtp.remote-ip=77.238.176.205
Received: from sonic306-19.consmr.mail.ir2.yahoo.com (sonic306-19.consmr.mail.ir2.yahoo.com [77.238.176.205])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FBE606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 11:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74FBE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.fr header.i=@yahoo.fr header.a=rsa-sha256 header.s=s2048 header.b=eX+1niVY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.fr; s=s2048;
 t=1798457036; bh=0fOJXRJiKC5KPUScLn0jUck3ze7P187VAVF7v5gDXWo=;
 h=From:Subject:Date:To:Cc:Content-Type:References:From:Subject:Reply-To:Content-Type;
 b=eX+1niVYOzgtCR0nQziESVLQp79XfMYd162rGGBlFJIq8fyMIrPB3dej3k6/+byhbodu2vux8Ga
 xgXd9z5RUWOMR3FjQRhUcjWe9vzb9EV9cGZt+UQ5Mz2MgrjE8wj2fU9O5X8wlqq9Up3ILQTDrIw2/
 0Nhao8PDxb7hq11rqE+d6Ve7TceaXAIxTWiQuDEDQHmZx1y90Vwm3cSnXRD+ffoFcn1plBCsASaOD
 omRGBHckpE3xyA1PeNN850iR25iBGv2jf6k4WKnRRdr/9eVxhcla5fSgwdxij2iZPS4ADNdZtXBQF
 FZLuCH9yqFVwtS0jysh/xIO6FF3Op5swjmPw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798457036; bh=4EMhVaZ1bS1UaALklDphZ7c1578JIQFRSIZujueWrHx=;
 h=X-Sonic-MF:From:Subject:Date:To:From:Subject; b=HODsM2hy1fJQBdm/hv07wytiGT+
 V9TR+YEy0/GhOwMs8Ayoh2VGTGHLSUckoHPOwPVIcUwORJYUGiPG8oc6e0wHa6U4qfC3EcpkOfPcA
 Ke23cto3VZ2xR5Q+iixc+ssJwUmbw7gQ+HY5kDj8RFVy+OhXwMPij8+zpZoH31xTqUjEXoIzVlQIU
 ZSZeo1X84cNltVqSx/ichdmo2L2Ar+OzBhIri98K6cTRVuGu7clUUp0VMgPc+AbDiFriVQdHeN05B
 B1iVFEmWua8mL0LdBA5R/AOVeX6nMLdMJUOzZMKXGcwDriuz7ZKl6uMFU5LPrfYOpLx+eQkGCYeXI
 JXqpT6Q==
X-YMail-OSG: ZDz9j10VM1nNAmso_XKl_SmK2ym_hfe1mSMURDE4bcT69bvkh6vv6OzfLp0j9Ef
 hJSK91FKf7QG4lO62dD0XbeY3htTsEAk.NBSSxtPj8Ay7MEiB95pCGDSN03EO3y_sOyClE5wUzoF
 Ud7YYdVM8gu3tcOhqtqRJjQZrgy_ZgKlF9niUy1s3a.HSFsu4.O0oecauItv_Pv2LDdMv1cedLvB
 NHMH07NZ1wlVWRp_t611etf3xrAnLVwF4kZoOkYm3jDaY6kpIFM7zgg34PTBk9_62J4CMLsOqSGE
 ddi6BRiLDafOmE1wV4v7qE8G3Ns7mF7Fdwk30JKmz0w7HgrtzxHt.QFcmoRSOvuBVnCMkG4Ir19Z
 NOuwjx2qsXBlQgAWx1XsQ9a77g20ucrPncdL02DCBVwLs2lVVPkuGPQj1xvKLYx.UL4ic_aBnMI3
 mv6Ux10lU44ecazR87NuQKQjr12D11LqoGKhomacRo_xldpxheRGy9.HcnSMpNP7jX92A0Eui4yu
 7N4I9vJmUWDlzj_faIUllv95ClNTPQU3RXGa965Z6Dej8VvXY0_UzblbthPhy2VGH6g0IZ39sDtU
 9Z7CPmrRU1yiyvrEue42Je.qtmw.b8sdZyxnzhbFAijDkraZx5phrHseOlH_Nd5LyS8BzS36Mr1D
 JpuGYA2WNGL267YmagSezgx1_2_sbpQk.YrCFnfpR8p2L3IjYFO6kOi.89CSloVv.wEocZ8bt8ch
 oZQXIqiYndZSem8RJv6Y2MvoMMpHGs29B.yRtilmIoiRYpVR4pv18L4dwmse3PSBnHDwfdNEqJUk
 mCDtorIBulfMcXb8ljEomdZcO15NN9pImYybuNQgud8QLJxw8TkB4C_MixT3W7UHQjchNfKpn8vx
 3rEU_wXHe39EaSEzon7mbfcdOvNwJfBVc8zCDpgOh4TvfjlFv3CauwFDSEyJ2SG33XRpMlvEyMnQ
 xznTsIwmod_0EE58OYQvTWzUx7aBBp65U6L9lomH4JEsaUxoY6infGd9bTCqeXLiyTi8DoJiJYO2
 p89Y3ld2t.O4cvGyREdDDE9N4ToYbUhbx4H4bItGm.wriqiphPuKHho_iXfbxWhsnZcymR5uPrVL
 QOqy3tI5Mtghe1ptose7axs4KV_x5Ic.dg5CT4YkmkShVKPnXFlOhQxGB324c5NJz.GPctfNt3co
 .bu4hPK3WN8tMxfAhWhnylEpPcx26KMJ16PYeKCljC4HNnETUOQvQF8i0I_NGTwi_6C5mE.nFG9y
 q9XpPVmzqoQo0MQZmPxD0e0NR1BbX61a9VOrhp6OsR8z2QbakActpkbG7LfdbxRg0tjS.LhdZl0t
 6pdXVSKpMFgWeZ3261Rapa6iaFWd6DkLOMCVWscaskJ2Xrw0l2oWANiwmCTQPzwp50DEIoD1aeLo
 x1ellBHri.OZilN8IzdDsqNXXaC6nGdJn.Ce1gC6mtgzqwm0d86BfPSvr_dFBBNM07uOS18C6yCM
 CeFKPaiLR7EkrEA4atA4FY.bgUPpQ16TTljo8pbrZP48r.Y1SL6v4uVm2hKFA4geSPO9.dxsmWAF
 J4o2JYlq7t7dGpbVMl72PhWwlenBIR9FVE4gEHh0azz26xTy4S.hcoKrsDd0BPj3H.2hhxcE0HLk
 f9ofuly9pl5NC7yaw.gQexiWMnst9UIsKmXzKkxQhPwOk2LWLSuGvN2zbB75DbABp.ZL9cvClAd1
 HtGAo_sdNXUQk387AaptoSC8Zh9m1MkBeO8f01M80C1.H4T13gLsKU72U7BjfvbpwOo_SbT50JCP
 b92AJnK0916TsNYvKiDR1tbkfN9NS4G9JRguWfkmJgs2yG4Sn3mbjrq8IHQxGx7tSPJ7FP.QX6YE
 hXzw0Tg3mjKMITrJaO33Kgy085VYl8NAaX16Drzuv1cYmoJzlv8_g1TnhXkwPlAUugwtb6JP2qgJ
 8Frg6dTigh4jxeCnjz.z_fEq4VltM6o0wlXwlFRv_ekO3vS_H9myd0x.vybm2unyw6onVmZWUFvH
 9S.V_b2O3ZJsIjmtyUs81TRl.Gp.2BZJuFJONXB.nC9lAnh5SasBl7RTN2pWhlw8zQP8MOEG_BLL
 27JkMK56mkJoCecXYufdF.9L9bb3HzBSjvePol.HP5117OPO.X7nEfWFcJXC97vqTI5fAoa3ZxOq
 SaedWdUcWc3xDvhGlfNOaQ6gAeC7lhPkLseDXKsOkUz1C_HiPwHTwSTK33MkJUwQkp7y0Cp66E3r
 N9aj1yERbGVSjza4YNcnp.Smsu0pcLwCJpiL_Sh.OvGkJKF6AdT_H4ApTgQ--
X-Sonic-MF: <geoffroydestrebecq@yahoo.fr>
X-Sonic-ID: 7c5a3d6d-1292-4d79-8a5f-1fbc383567e7
Received: from sonic.gate.mail.ne1.yahoo.com by sonic306.consmr.mail.ir2.yahoo.com with HTTP; Mon, 28 Dec 2026 11:23:56 +0000
Received: by hermes--production-ir2-7c4859dc89-622bg (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID fab33c16e56e099cc39a1ae1c4141cd8;
          Mon, 28 Dec 2026 11:23:55 +0000 (UTC)
From: <geoffroydestrebecq@yahoo.fr>
Subject: [BUG] x86/microcode/AMD: early load on Zen 5 gets #GP when the patch
 straddles a 2M boundary in the initrd
Date: Mon, 28 Dec 2026 11:23:23 +0000
Message-ID: <-btlHK2HJyjbXUJk.4494@yahoo.fr>
To: "Borislav Petkov" <bp@alien8.de>
Cc: <x86@kernel.org>, <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
References: <-btlHK2HJyjbXUJk.4494.ref@yahoo.fr>
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

Hi,

On a Zen 5 laptop, early microcode loading on the BSP fails with an uncheck=
ed MSR access error, depending on where the initrd lands in
memory. When it fails, the BSP still has the old revision in init_amd_zen5(=
), so RDSEED is disabled.

It fails on every boot where the patch crosses a 2M boundary, and works on =
every boot where it does not. The link to the 2M boundary is only a correla=
tion, over two different initrds. I have not proven the cause.

Hardware and software
  CPU:       AMD Ryzen AI 9 465 (family 0x1a, model 0x24, stepping 0)
  Machine:   Lenovo IdeaPad Pro 5 16AGP11 (83SJ), BIOS T8CN21WW
  Kernel:    7.4.0, NixOS build, not tested on mainline
  Microcode: linux-firmware 20261224, 0x0b204036 -> 0x0b204037
  Boot:      EFI stub, initrd passed through LoadFile2

Failing boot
  unchecked MSR access error: WRMSR to 0xc0010020 (tried to write 0xffff888=
04cbfff56)
  RDSEED32 is broken. Disabling the corresponding CPUID bit.
  microcode: Current revision: 0x0b204036

Working boot, same kernel and same microcode file
  microcode: Current revision: 0x0b204037
  microcode: Updated early from: 0x0b204036

Address of the patch
The patch header is at offset 0x46f56 of the initrd, whose first part is
the uncompressed microcode cpio. The patch is 14368 bytes long.

  boots  initrd start  patch start  bytes to next 2M  result
  4      0x4cba2000    0x4cbe8f56   94378             loaded
  2      0x4cbb9000    0x4cbfff56   170               #GP

0x4cbfff56 matches the address in the WRMSR error. The kernel version and t=
he microcode file were checked for the last two working boots and the first=
 failing one. The two initrds differ in size, which moved the start by 92 K=
iB.

The patch itself seems fine: later in the same failing boot, all 20 threads=
 report 0xb204037 in /proc/cpuinfo.

What I could not explain
The early direct mapping is built on demand, 2M at a time, so I first suspe=
cted that the second 2M page was not mapped yet at the WRMSR. But from read=
ing parse_container(), it goes on to the section header of the next patch, =
which is already in that second page, so it should be mapped by then.

The patch is not in reserved memory either. The e820 map has one System RAM=
 range around all of it:
  BIOS-e820: [mem 0x0000000009f3c000-0x0000000068ffefff]  System RAM

Trace from a failing boot
  unchecked MSR access error: WRMSR to 0xc0010020 (tried to write 0xffff888=
04cbfff56) at rIP: 0xffffffffa84f18de (__apply_microcode_amd+0x8e/0x1c0)
  Call Trace:
   <TASK>
   ? load_ucode_amd_bsp+0x103/0x130
   ? x86_64_start_kernel+0xc5/0xe0
   ? common_startup_64+0x13e/0x151
   </TASK>
  Linux version 7.4.0 (nixbld@localhost) (gcc (GCC) 16.2.0, GNU ld (GNU Bin=
utils) 2.46.1) #1-NixOS SMP PREEMPT_DYNAMIC Sun Dec 20 20:38:16 UTC 2026

I can test patches or boot with extra debug options. Keeping the current in=
itrd should let me reproduce it on every boot.

I am not a kernel developer. The analysis above was done with the help of a=
n AI assistant, and I ran the commands on the machine myself.

Thanks,
Geoffroy
