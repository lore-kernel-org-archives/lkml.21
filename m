Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734781;
	b=M4n3xbbxaonhEQO1+Pym9/NSv/Kf8Y+7TjIxziJOc5nrJFJ+R994NJgwvkTbdB1b/AMb
	 DlImofZq4PZji8GPu9dGhZvuCq86Eh/pmkai4fOH2kaGu6dw7o+ids4I+vJwalyGqYyln
	 NKUPe1L6ap7CWx/3iHVYFbb1EisNuVDUVJAgt6OHxd1l0GZIfrHVFZk6j6bOujmVNugmO
	 Kqh/XZ9qZ424cgvRqwMDondKDCfV+cZJC9lwUsc0eavlafa0j5ZZ08pl0CiPMKeYBqspr
	 R8MiCZO0u5DhSzeReh95LqbwWhWpchoea/0z9Rqw1vrG0nnNsoe0VJ8KITC7mzWYPrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cLWa2QKNLG+6Gt7bJ9U7tf/xejzEAyNVeJdGTjbQcZg=;
	b=MKKOg6PjVDcjmmxQ5VFiPZFSrRAdDNcxwdEu2KtfpnESA0f6BopyJS1uJLTrHJyR8n2m
	 XrUOta/QB/5XZYr9tL0ss6tsU6KyC7HzmcoObD1LZpKNvOGRMi2Mb4qKxWNx8MfKXsRLl
	 qB9VMRpKgTK05FTYjkjAwP2DqrGDZJEnZFVitIc6h0I0L5ftifK98hhQw2NjlpSCWRKcD
	 xVMlJm0z5G5i+AXxv4hKFb9w4O21SNwPWz2JtbvHmHElZ3HxTjFcgcKvHxqMa1agxI9bJ
	 KMRbLeTqCfcvFCYHl1aI8/8YfDbOoItiKb+Gqdxx7tES9mo5o3s6JfKRt02SnnIQS3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nsX56PL5;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40BD4606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 12:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40BD4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nsX56PL5
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-385d8a00598so6245505eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 04:59:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796734780; x=1797339580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cLWa2QKNLG+6Gt7bJ9U7tf/xejzEAyNVeJdGTjbQcZg=;
        b=nsX56PL51hYyDnpqMUv34Qy0xLGSHP5oLT81v9RtsctHA+7PDWr4vflfuyurF6F6By
         ShGDlmfFB7sTlqIJqaM1WBDWmRBmOggw4l9nyTYxb0zdaY9NK6WghuoT4gPKAr1UMVii
         9QgU7TP9cmTSWKy4KEyISDyrLxD6yRPymnuLToToGshGqoxt7Zxz+dGNdfKdzPd2MSPe
         m6H869bfoFqAAtQnYXwxBelb+jvjBDoMvuPi1KhwPNb2yoDbh7LvCv6HYfDgy9dewqqH
         Kc0Ct8N1svC79vaXzwTBsU0TiZrP3+h7O7k1IFkv6X0KIt2m49Oag20MdO7fRWEsiH3g
         3GzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734780; x=1797339580;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cLWa2QKNLG+6Gt7bJ9U7tf/xejzEAyNVeJdGTjbQcZg=;
        b=o97vy3PXDQi3Johhpgt7i0e7IrgjqtOSkwsyMnc41Tnizrj0fro/rFU2ADnLdr889Z
         ohZqVbvYXh1TKUKuzATpdHnhDwiRjKcAmwiXi74AEth/0YG4TSdqjxPuKjZwToZacqP0
         MX5YXTNTfM9AaArriu0Qee78bR0Qi+K/O7Z43/emPkBzLbW79i8cB1qKVdk6SxggIm0I
         2Tc95UBckscN23JV/YZuM4BbUfDQ/pGEftRc0DDuvlWReCTicjs6Bz1NIEhZB/hjNKog
         +Xiqv+HGrZe1Dw1zSZJBUBltIzzUhk3+xfjlFr+VI4Re2Uz9MrUCB4uZCgsZCcLEvTAe
         srmw==
X-Forwarded-Encrypted: i=1; AL+hErExoMUIoMimdVajzzKlVUGF0d6oeci5k4/LbHBFF+Ks3V/jTMb+1TB2zx839epIFJAvIeiRBumOQ0NDXM8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpwAx6XI9mn6yyshZsXVscoQcuIAFUMgBSWZcVWpQjLLxA49l+
	CxeE/NzuYcTNS5uocd96w9d38Vdc4TBS2Y0e/JeShYCRLRcJIEw2wBFT
X-Gm-Gg: AZFdTZdM1V0FphGEMu0/2xsLdzHMPewfDyTnZ+ThuavcktgT50Fvg7zvI9928YMHIx+
	uJDLuIxVpl272whnShAdWurZPD8CAkB/T/+mlPsVZ2XV1q4z2U8FX2YM7R6JGYYOfJ5sEAFpk/5
	eV5GqK5knxhIqJJu8gLDuT0yy4NwtLdyzDmBLpqXckgFGxX5mKzzF9pt3XcdypFGR52FF3jVIHt
	84XR2WGRn0g3rPMgkvPXZwgzky/KYoSxcgYZVsWzmwN7HQCtDCURFW245kDhJydOFAruPBDliMh
	2jJrNqXsK+eOtaNRRQRXm4Ur99M/eERgZ0mqU/9c5orQq339SQxciazjw/C8mJzp5Bu7nlZObG+
	dFztIrBmqCXxN3pua7cD/NjtHjKAFoJmTxPsvtwlpiAluyL6spMuTdmMlfmy+UmO6xo3oAhlpY2
	lpdRpuiBaXB9+AzKUYtZvh0Z9JSjPuIVplcsSIh11E/xSwv6J8BgCBPIQTPboBHraYwE10TzpVb
	FJewtj06jm85Gz00k3CkqJVy4VbHFEogjxkRVI+vmdkEJKZ3G8p5ND4+xtrkx47MBJWsmu4ZOTI
	To03If2UlJctrCzB1kYpnkMP4Z/DSQQi2mjhjMegFwok5qQny+QuJDUKUUQmnsl5xax9t8yV9no
	=
X-Received: by 2002:a05:693c:87d1:10b0:389:a992:beeb with SMTP id 5a478bee46e88-389a992c168mr2934217eec.14.1796734780296;
        Tue, 08 Dec 2026 04:59:40 -0800 (PST)
Received: from LAPTOP-450UDG4J ([223.185.130.218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm56691352eec.23.2026.12.08.04.59.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:59:39 -0800 (PST)
From: Yogesh Gaur <yogeshgaur.83@gmail.com>
To: arend.vanspriel@broadcom.com,
	linux-wireless@vger.kernel.org
Cc: johannes@sipsolutions.net,
	brcm80211@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	brcm80211-dev-list.pdl@broadcom.com,
	Yogesh Gaur <yogeshgaur.83@gmail.com>
Subject: [PATCH wireless] wifi: brcmsmac: fix shift-out-of-bounds in
 wlc_phy_compute_dB()
Date: Tue,  8 Dec 2026 18:29:30 +0530
Message-ID: <20261208125930.2171-1-yogeshgaur.83@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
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

wlc_phy_compute_dB() reads the second most significant bit as=0D
tmp >> (--msb - 1). When the sampled power is 1, fls() returns 1 and the=0D
shift exponent becomes -1:=0D
=0D
  UBSAN: shift-out-of-bounds in /build/linux-t3H3uO/linux-6.8.0/drivers/net=
/wireless/broadcom/brcm80211/brcmsmac/phy/phy_cmn.c:2512:27=0D
  shift exponent -1 is negative=0D
=0D
Decrement msb first and read the second bit only when there is one. The=0D
dB result is unchanged.=0D
=0D
Fixes: 5b435de0d786 ("net: wireless: add brcm80211 drivers")=0D
Closes: https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2175538=0D
Assisted-by: LLM=0D
Signed-off-by: Yogesh Gaur <yogeshgaur.83@gmail.com>=0D
---=0D
 .../net/wireless/broadcom/brcm80211/brcmsmac/phy/phy_cmn.c    | 4 +++-=0D
 1 file changed, 3 insertions(+), 1 deletion(-)=0D
=0D
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmsmac/phy/phy_cmn.c=
 b/drivers/net/wireless/broadcom/brcm80211/brcmsmac/phy/phy_cmn.c=0D
index 7eae73ef7e94..2f57b2c37f29 100644=0D
--- a/drivers/net/wireless/broadcom/brcm80211/brcmsmac/phy/phy_cmn.c=0D
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmsmac/phy/phy_cmn.c=0D
@@ -2193,7 +2193,9 @@ void wlc_phy_compute_dB(u32 *cmplx_pwr, s8 *p_cmplx_p=
wr_dB, u8 core)=0D
 		tmp =3D cmplx_pwr[i];=0D
 		msb =3D fls(tmp);=0D
 		if (msb)=0D
-			secondmsb =3D (u8) ((tmp >> (--msb - 1)) & 1);=0D
+			msb--;=0D
+		if (msb)=0D
+			secondmsb =3D (u8) ((tmp >> (msb - 1)) & 1);=0D
 		p_cmplx_pwr_dB[i] =3D (s8) (3 * msb + 2 * secondmsb);=0D
 	}=0D
 }=0D
-- =0D
2.53.0=0D
=0D
