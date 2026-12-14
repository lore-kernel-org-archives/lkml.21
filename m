Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278510;
	b=C4imf8zaSVTky7rUOmvYsgdd4HS62q9B1baK6ndj+Le9t/9/4vUfziu+1u+fCFxKITDO
	 aHIgPL5bpTWI6AP+ToTyOGHCTUD1HlagIM8pyCW3HZyDbYx6wjl7B/Q3VeYYiBfYyvH+/
	 NpFdVuiFh/4IR2/FlkoR7U2t+T1j3F2GO2BfX2nhNuz1ZZ3rrChWLlEEqQ6FEi55tB4uz
	 /LbkPmSwzokzCNJj3IO2M6Zmsgnrh0OxMdmHkbvNyvwhSUGoMq84cw/1ZCH4yBJdEc5mm
	 XNwjrkxCzeKNYyB66CG1xwZ0mnnTEkXirs64neg5ZHPckXxcHmR1D8BQypR/0AqAoKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278510;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=+YV8tKYCZ3jh/AS/yYwa1hduqBQMp7pmfbCVstXqTWw=;
	b=BRc6RJXfLuormd9Ao8fjqB2hfVDSYPBQ05FOzRP917/Oy6hgb8d4+8gnMJNBGr6qudYz
	 P/+ofYaswy4DL9uAMgxqzN5TvQXXLlKLuD7Yuijs4PwGaufOlJunGCa6TRcRzf0/FdzPe
	 7ZpNnX8eMCG/2pJdVeQFSG2Sex7I6IFQwe8vFGJKTggMPkA4T0GVG9FolwnZgiaS8kqMr
	 GTjoKEE2+oRkMfCa+AMdlJ2k5Cjd0On/oD1Oq6pVgzxR09zljHY1FhYqBI0sd6OJpgbyQ
	 5uEj+BpNmAF9T3rTl5R2jSzdRRQeuUUAEEkV3uQZA9tBoQiWLJ9N2L0zm1AGpTucOMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="Tc/v/n8M";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sR9ow6D6;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1770606A31D;
	Mon, 14 Dec 2026 20:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1770606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Tc/v/n8M;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sR9ow6D6
Date: Mon, 14 Dec 2026 20:01:46 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797278507;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+YV8tKYCZ3jh/AS/yYwa1hduqBQMp7pmfbCVstXqTWw=;
	b=Tc/v/n8M7qX5K4rGp4bI7rDyye+uWRquH5We81bWGxv7Xo7AbnyfTizCSI7aTU+ETg6OzJ
	gpKtwcK+QXs9ekghk0wE290WdQ2s8iV/YVIFx9iSuyZZIpC4m3EffXeNCDvmBiPkTDuuch
	JUaWN7tfsv3MSj0dKNgP003IcMQB/efc3d5r/lDZNb1H7zCaOjjMYMFwg1vqBanJ3VADYj
	55SSFfgYgTyoj8ehXmIGb1t9eZkSAQvh4r/NM+LP+TKrVS2de9TW+jbxm2DTUPmHtTE5Wm
	bu/izZ7FlSTidbWwfpKvbz/9aWRgSu+i6MJHopByWDZRYVvufeaf+Jc1Qrxu9w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797278507;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+YV8tKYCZ3jh/AS/yYwa1hduqBQMp7pmfbCVstXqTWw=;
	b=sR9ow6D6nAq4N6c5orYB3jJ3L8dnr/Ozay10TFH37WMrP4GEyP1/av30A401PFl0HDMHk3
	38MPIlcVlD3MNZCg==
From: "tip-bot2 for Magnus Leatti" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: x86/cpu] x86/microcode/intel: Fix missing Broadwell-X in
 old_microcode defines
Cc: Magnus Leatti <magnusleatti@kernelriot.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261209193104.1251538-1-magnusleatti@kernelriot.com>
References: <20261209193104.1251538-1-magnusleatti@kernelriot.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179727850634.3375513.11975983002509236024.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/cpu branch of tip:

Commit-ID:     9a47304ed696e0b56dafc5a590625d5a9949bd81
Gitweb:        https://git.kernel.org/tip/9a47304ed696e0b56dafc5a590625d5a994=
9bd81
Author:        Magnus Leatti <magnusleatti@kernelriot.com>
AuthorDate:    Wed, 09 Dec 2026 20:31:49 +01:00
Committer:     Dave Hansen <dave.hansen@linux.intel.com>
CommitterDate: Mon, 14 Dec 2026 11:51:51 -08:00

x86/microcode/intel: Fix missing Broadwell-X in old_microcode defines

The old microcode version header is generated from Intel's microcode
repo[1] with scripts/update-intel-ucode-defs.py.

Broadwell-X (06-4f-01) is missing from the header because the repo
has its microcode image in a subdirectory and the script normally does
not find the image.

Add Broadwell-X to the header using the microcode image from version
"microcode-20260512".

[ dhansen: de-LLM the changelog ]

Fixes: 4e2c719782a8 ("x86/cpu: Help users notice when running old Intel micro=
code")
Signed-off-by: Magnus Leatti <magnusleatti@kernelriot.com>
Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Link: https://github.com/intel/intel-linux-processor-microcode-data-files # [=
1]
Link: https://patch.msgid.link/20261209193104.1251538-1-magnusleatti@kernelri=
ot.com
---
 arch/x86/kernel/cpu/microcode/intel-ucode-defs.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/x86/kernel/cpu/microcode/intel-ucode-defs.h b/arch/x86/kern=
el/cpu/microcode/intel-ucode-defs.h
index 7f463c8..f3adf4d 100644
--- a/arch/x86/kernel/cpu/microcode/intel-ucode-defs.h
+++ b/arch/x86/kernel/cpu/microcode/intel-ucode-defs.h
@@ -120,6 +120,7 @@
 { .flags =3D X86_CPU_ID_FLAG_ENTRY_VALID, .vendor =3D X86_VENDOR_INTEL, .fam=
ily =3D 0x6, .model =3D 0x4c, .steppings =3D 0x0010, .platform_mask =3D 0x01,=
 .driver_data =3D 0x411 },
 { .flags =3D X86_CPU_ID_FLAG_ENTRY_VALID, .vendor =3D X86_VENDOR_INTEL, .fam=
ily =3D 0x6, .model =3D 0x4d, .steppings =3D 0x0100, .platform_mask =3D 0x01,=
 .driver_data =3D 0x12d },
 { .flags =3D X86_CPU_ID_FLAG_ENTRY_VALID, .vendor =3D X86_VENDOR_INTEL, .fam=
ily =3D 0x6, .model =3D 0x4e, .steppings =3D 0x0008, .platform_mask =3D 0xc0,=
 .driver_data =3D 0xf0 },
+{ .flags =3D X86_CPU_ID_FLAG_ENTRY_VALID, .vendor =3D X86_VENDOR_INTEL, .fam=
ily =3D 0x6, .model =3D 0x4f, .steppings =3D 0x0002, .platform_mask =3D 0xef,=
 .driver_data =3D 0xb000040 },
 { .flags =3D X86_CPU_ID_FLAG_ENTRY_VALID, .vendor =3D X86_VENDOR_INTEL, .fam=
ily =3D 0x6, .model =3D 0x55, .steppings =3D 0x0008, .platform_mask =3D 0x97,=
 .driver_data =3D 0x1000191 },
 { .flags =3D X86_CPU_ID_FLAG_ENTRY_VALID, .vendor =3D X86_VENDOR_INTEL, .fam=
ily =3D 0x6, .model =3D 0x55, .steppings =3D 0x0010, .platform_mask =3D 0xb7,=
 .driver_data =3D 0x2007006 },
 { .flags =3D X86_CPU_ID_FLAG_ENTRY_VALID, .vendor =3D X86_VENDOR_INTEL, .fam=
ily =3D 0x6, .model =3D 0x55, .steppings =3D 0x0020, .platform_mask =3D 0xb7,=
 .driver_data =3D 0x3000010 },
