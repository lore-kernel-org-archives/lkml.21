Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008727;
	b=xS3mRCgMquMXiOKSik47ViJkPitAdlWCGT+h/upQDZb+xZWr2T1CkCs9x5qw7IfKvLnC
	 IX1CNreFdYkq5fnBD+xBVWxE+WdnVhs9M8GCP/fITa0JvShiUUYWGo5bWwzZgVg9UZoNn
	 pa7lZUedolfoocK2mwuBr3n4Yb6lHpqrjUAG7TZuyOFIE3cz9+UmUR0kCh9iWcPVU2p55
	 b65G0KA/VapmqL5PYjsQJs2MqZTViqZd2InrbodOQ7+52HvRKply/Xagwke1DUB3gSwhP
	 1hVfs50UX2huAgMBhAO8jkOmqfurE3asGYXJuhPaUJZLGJTSxvq1I1KAeRzM5/ZyeOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=Ebhk3a/O6CWPrmSrda3Qlt3jMDjcR/SNoAhFMpvf8VU=;
	b=q7yb0KQE2bd9BeOPFvhT7JmaCujAecANmP7PIwHyEaXohG70Fju/YcP1/A4B/SlRUa1e
	 Tt69EowX/DgkoIUFdj1zZiVKJZxEc6nS3rpfffD4hSBdxtinr5RPspQzE/fzhv0kNRSiD
	 Dkb0Gcj5FX0bNbVcd0HyYLiQZR+09zNOgtSBZQJTinGTXOAIL4DwlkWLxfSTB2kR+591B
	 TJjZJRYvOFNfhYCT26klh1IWASfi4d804UujHp/95jbCv1K4QzrpYsONstj0U8T8Iys9Z
	 gDI+NKg0Qq6WJAyJ4q0jQRRrH+mPLyp7Gf1fZYIe/3fbixpmo4K1trqgKvHngixYeyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFyKu7FZ;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C520606A698
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C520606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFyKu7FZ
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a358881793so709749f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:05:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008724; x=1797613524; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ebhk3a/O6CWPrmSrda3Qlt3jMDjcR/SNoAhFMpvf8VU=;
        b=vFyKu7FZBxk1M+qnL6AXEzDdLVZ03RhcH8SV0M3owp4GoR3HJ/LEAmhxxmA9Mn1cco
         jdX+fKSfUCahyUwsIp/IuyAHwhTmLKKLARo2Sd6SVcrP23X7YKuBXt46A8ixk0cmn8gt
         mJ0FZgAu1zQOhhBLwCQ9CpfTPENN+8m8yuP47VkGcyZgVm9KOZTnBBOkzuHsjA5it3ur
         TGpISArUQCqjW7DKJQnLmBB16LszDDihplektgd9RM39MzFZ1pmqGnScvPOGXUnVIOa5
         EQyaP8PrUzMfe+Bis1nV2ap/jw+JoOFPb2KUUHxFTP2bhe6xsiAD2iC4Sa/lBTcC/Mx3
         1e4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008724; x=1797613524;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ebhk3a/O6CWPrmSrda3Qlt3jMDjcR/SNoAhFMpvf8VU=;
        b=BnC79dL0eHn+JXQVmqruOEjKBCqByjaKhm/DeVTv/qI5oW+V4K9BKSseJT6Jf/KUrP
         rJuCBGc3evBRGLZsz7RL3YL4RCAy1GaFvEGlKnAdPRZA9ftCeBNgiws0AVdYBd0Xny8V
         4NX3D5CcUMAsxZ3jdzERGsz1ygSUbcrdXDitYtsjdbLcLH/aMxTCwtxyZspWqTucU07A
         NYMXT7OSqJn5pKwK2mbeE6EHSLZQXPaO2lqMtPdLC2XJZP0OpjKlKKU1EV70QVEQOH+0
         +DfXYrWC82qnNnFjWjTNR+peEJm/xL+yF4sJwU8Mng1VFlE13RBRocFI8L/+ygh/MAXu
         z8Gg==
X-Forwarded-Encrypted: i=1; AL+hErFRXoQ780rdiYvy6w42L0AMwAdVddCyAcTa0SAlS5Vy0hMnf90YSKkFQgcqcAJprDuH9LANDMmtu53nBX4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEq5JHVS9DjEeHrK6b+hnDrLNBNXQZnPwkfqmQOgwekR/b4cMs7
	mrPxJJNVLb2nFDBALoRp6UjphV+vBHmu+YjOr95lVYN8EMuwBcralG0Z
X-Gm-Gg: AZFdTZcv1BH5Ukh1HBNJniOxCOrenOhoCxn+ctmuOJ6C+LqgbF4EUuEebsFTU6wE7uw
	5MDuxdRDqx0yBsXAlafmXl7JyYj9/GY4S+y2o4SI4GQtwmP/sV3U/+lgGlr1A/MKa3j8e6sd3XN
	qIGHyj0QfK0f9+dBj0os+gd9QG4et80t6LCceDRyGxnf7N+Dh6zOqOJeJoUQSuYqraI63ovp20W
	2aNJhJg55pRaOp4GXY3l5H2Q+/fQ7+FJz02lOkpkaY6VHgCtnkMcPGE4SgWNWQAR7W1FYNTLu+9
	3F3z78J3aZfhHZWR5xGqyLLR/OJpahBFigKR7M2KoilIbF/wdwjdmNtCgGniKjzVFy4GjkkyPok
	QPnVv6R31Qsu8hdI+S3hv+XWRbIXpagcFrzcel71gnywDK0s4Jbwtknovrl6LzHUpb0/PRweMtW
	5fItmPhFgjlAi/AHh9BAzwpYXHNx1K6jefBbGykVhTrCifTf3ganaBfVWIFVUYtT59SIdGj9Fkq
	TKHP1DLQZwl/k288UvQY7vezxVjg3DcF1lkh6OsU1+Z76M+YGEDIhBNiVD7fExCuK/tIwQaYUyF
	zDXo3cbpflHg48xXjWQqe18abaUO6BCzC0J4P4TL8etRcYTriCBTfCVXBmV2s5jJzZEwbTNUuNz
	a2oBwJ5PaVya1C4ZWw18srR8xO63KNzjbGoiHVmCCMcbP4JChIjJMMX6Tz63gxe/u25mHcxGpTA
	LdLDXj7b6o1ZlhNX4OWdCbrpRq6dMJbqsZ5uxxXYdc7B/h+ZexEFYBGCb30esQb3WSqCugVBtB7
	RYrT69K6LmrDkxp2bQ6L+TLyGm939BuoEs4e19pEfeKntG1H8xAFpjbQcho7eFc6FntFmfkz8Fc
	mQ==
X-Received: by 2002:a5d:5e8b:0:b0:4a5:2e5b:51c2 with SMTP id ffacd0b85a97d-4e33ea6c14bmr5881438f8f.29.1797008724516;
        Fri, 11 Dec 2026 09:05:24 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290baa3sm6291061f8f.46.2026.12.11.09.05.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:05:24 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Ryan Walklin <ryan@testtoast.com>,
 Andre Przywara <andre.przywara@arm.com>, aiyengar1990@gmail.com
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 Arun Iyengar <aiyengar1990@gmail.com>
Subject:
 Re: [PATCH v4 0/2] arm64: dts: allwinner: h616: Orange Pi Zero2 GPU DVFS
Date: Fri, 11 Dec 2026 18:05:22 +0100
Message-ID: <xb9KDutKStGzF6YkqbzRqg@gmail.com>
In-Reply-To: <20261211-h616-zero2-dt-v4-0-51730d5bcd90@gmail.com>
References: <20261211-h616-zero2-dt-v4-0-51730d5bcd90@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne petek, 11. december 2026 ob 05:48:11 Srednjeevropski standardni =C4=8Da=
s je Arun Iyengar via B4 Relay napisal(a):
> Patches 1-4 and 7 of v3 were applied to sunxi/dt-for-7.5 [1]. This
> v4 contains the two that were not:
>=20
> - orangepi-zero2: Keep VDD-SYS at or above 900 mV
> - orangepi-zero2: Enable GPU DVFS
>=20
> GPU_CLK1 note on v3 3/7: with 1/2 the GPU rail of this board stays at
> or above 900 mV, and the OPP table allows 420 MHz from 850 mV, so the
> 400 MHz temporary clock is inside the table here. The divider change
> is not part of this series.
>=20
> Tested on an Orange Pi Zero2 with both patches (900 mV floor): with
> the VE at the vendor rate of 624 MHz, 36 Main10 and 72 other 4K decodes
> at 82 C and above were bit-exact. One earlier run at 900 mV had 3 of 8
> Main10 decodes bad, for a cause that was not found. Control runs with a
> lower floor: at 810 mV and the VE at 600 MHz, 6 of 13 4K H.265 decodes
> were bit-exact; at 890 mV and 624 MHz one hot (82 C) 4K Main10 decode
> was corrupt. The floor is 900 mV, the DCDCC power-on default, rather
> than 890 mV. "make CHECK_DTBS=3Dy W=3D1" gives no new warnings for this
> board.

IIRC VDD-SYS is adjusted in boot0 BSP loader according to IC bin. Can
you check that? If so, it is maybe better handled in bootloader.

Sashiko comment for GPU OPP table is correct. What I'm missing here is
test which rapidly switches between all GPU OPP entries during load.
In the past, exactly missing ramp delay in regulator node or driver was
the cause for GPU crashes:
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?=
id=3D29219e5254abb48aa98feb1b5d7e7002bc917cec

Best regards,
Jernej

>=20
> [1] 7d86907c33fb, 05006ae70803, e39ccc7f7493, ce0fd2bf5732,
>     e51eaff703b1
>=20
> These patches were written with Claude (Anthropic); I reviewed and
> tested them.
>=20
> ---
> Changes in v4:
> - Only the two patches not applied from v3, renumbered 1/2 and 2/2,
>   rebased on sunxi/dt-for-7.5 2a36207d0e7b.
> - 1/2: shorter message, drop the regulator-core sentence (Chen-Yu
>   Tsai) and the incorrect vendor BSP sentence; why 900 mV and not
>   890 mV, and the test numbers, are in this cover.
> - 2/2: drop the driver detail from the message (Chen-Yu Tsai).
> - Link to v3: https://patch.msgid.link/20261112-h616-zero2-dt-v3-0-1cd266=
4230c8@gmail.com
>=20
> Changes in v3:
> - Dropped "orangepi-zero2: Add i2c aliases": the extension connector
>   is not covered by the board DT, an overlay that enables a header bus
>   can add its alias (Jernej Skrabec).
> - Link to v2: https://patch.msgid.link/20261111-h616-zero2-dt-v2-0-88d803=
0fc975@gmail.com
>=20
> Changes in v2:
> - h616: Add GPU OPP table: use <target target max> voltage triplets
>   like the H6 GPU OPP table, so that boards whose GPU supply cannot
>   reach an OPP's target voltage lose that OPP instead of running it
>   undervolted (found by the Sashiko AI review). No change on the
>   Orange Pi Zero2 (AXP305 DCDCC at 900 to 990 mV keeps all ten OPPs).
> - Link to v1: https://patch.msgid.link/20261110-h616-zero2-dt-v1-0-05506d=
760f21@gmail.com
>=20
> ---
> Arun Iyengar (2):
>       arm64: dts: allwinner: orangepi-zero2: Keep VDD-SYS at or above 900=
 mV
>       arm64: dts: allwinner: orangepi-zero2: Enable GPU DVFS
>=20
>  arch/arm64/boot/dts/allwinner/sun50i-h616-orangepi-zero2.dts | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> ---
> base-commit: 2a36207d0e7b2d347b502f606eb092298d296c33
> change-id: 20261110-h616-zero2-dt-acb4ccecaa0f
>=20
> Best regards,
> -- =20
> Arun Iyengar <aiyengar1990@gmail.com>
>=20
>=20
>=20




