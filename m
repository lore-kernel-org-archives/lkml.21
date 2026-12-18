Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797613946;
	b=Dt9GOYQt6/DENt0zGpK0IryBsh00R8PLLYnLetoBqv5KBIv6/V1w0nyv1hgJjsn/UzaC
	 iXWsmjGitsiiN+8jZ2zLzeP65aXOQI0nLqsApJ0Tb0yMGPyyN69ceoLEIqGZ6fatE8q1l
	 hw4r173YhiapIXcnUaD966sNewTfTbGNoxxEguqIGuBGHKW85riv7nna5Yl/TjfHm+oLy
	 Sq4MvOoErxj9uKGuEP9o3vAmIifEu5jYl4QiKYIYFbJtVVvw38VEEfltCTMu7UQUXaCBb
	 aWgpu08+R+n/zvm7QeHDmgm2iQTK27gb8i0xyUIRPVDigZuEi/bCcVWfmgKMuNHE0lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=vMX740IWMERwmQ1prcB/0V8JdsQdAUFnPvqZu3QZ0gc=;
	b=IuZknNlBZvOAOKBll2m3uRIuhnvnk5CprAhGHmkcqglAhwawbqLaW5I+T16BcaWQdNxE
	 MT6ToficNUPJWpq8Qe/T2BVOwqsKvknhlZWyu53iIq9gyI1C4U1vgwrHjsKgPnhN8Fb5M
	 E3Cq74UfbAitHxvN3RW2BquroY2nQf2yrAL3rQfleZO8rG2iCZH+/1bvPCwklJt3c0ViN
	 r7uAAPfpVEmk0bJ+RXHuL1jqX4hKl59OMH3alusDb0N+K3MKKQgdkoj4Jwgy7htI/JoM5
	 Bhxw9Ymivt68hcBzH/IgrmWM6ROF1uJWDS1F/k7XVpxGXEngd//H0xwBNteW13CyYLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMzwGd2E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD05606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BD05606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMzwGd2E
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b02c6ae58cso20773701fa.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:12:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797613945; cv=none;
        d=google.com; s=arc-20260327;
        b=FR2WS6JtV8DQc2DKH/iEZqfKAUYrXY0oMiV21ytPqvNWA74pwyaIN+w9EQEqtgWAku
         DrDMdYgFx04i/kxqv3Q/VOnKt+efW65MFFqinaiuklnhGS5Q8aNFruZDoLOHNiwdJrhM
         gtkMJhU0PG667Pt4roXT98mCF5WfXaa1E8b0TbWPiHQzO0gKeEteh34cgnYAMiCYe8dw
         meWpYEfk2NfgafrwtXpieW6V6GkWiHk1jtzE6xGOGXvdUGs8AuQ2EmT4QAQ6yYYSpk4+
         +fUSBBmuHmM5+3/3GF3YL5v1Al/XTPRDqaW8/VUoRrpuX3MtvtET+eKFlxd61w2HTt58
         DAVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=vMX740IWMERwmQ1prcB/0V8JdsQdAUFnPvqZu3QZ0gc=;
        fh=xwsl9324X+SpddE1YBU2mMoBejX7xM4yG4M0G1JVazA=;
        b=Aodok4jvaCQ0IXbIYgguDdeYl1T2rFSLW4fcKy3lNAKyuKt83giEgbGLKPD5+7TZUq
         sDtWY1pA+vlXKR+1YJ2JEUxRvycVARjypNDk3Te48P46I1Z2/kG/agDhnaIrcjL4v/EY
         rTNTeXKQJTAh4/4fR3pvhW8giCb+h/Ik1H/dBZDq6VaSsmRJELR/Jkob3TOlYcF4emve
         P9eVaddDe3vCh0OtV2ff9EcdEVqs76BUNd8C1edCA0/39md4jg2CAilIPRg8YOMsRF2J
         hiwWiGzD25PeOD4GJzXPVpucf0zoyEzmyh/jB8M1B00SgU8eciL7GHkehwQwRZmrpBwv
         63aA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797613945; x=1798218745; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vMX740IWMERwmQ1prcB/0V8JdsQdAUFnPvqZu3QZ0gc=;
        b=PMzwGd2ExOYr1MWNX778AektmJu/rFLyZKETOHSk+57oCr6I1k/y98wSVTIG+Dwomg
         s8B6HIp4HPwE0Ay/moNMH6hMYWNledyq38O3ZkAb1Dim0bbTnQr6jg+1cXnc4ZHx7Z/S
         oGi5QtUohhIwfAFrfmU9nIyWgAiuFLGfbx1+2m3wxFynilavoQSLkNPAOi+1TW0mTrRX
         z6BFjgSw6DDWLvXytItfcqic39jHirjKFqIjojE7prAxM6/8ZoNi7UnsUNLESfFbNAzF
         q0E1PUYHwwWs1NmPzRNpWIE1hx3/o7Ed2Ja2Z5eVjL7/3m6+QW+nnkAg3KheHV7K/UJ5
         AOnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613945; x=1798218745;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vMX740IWMERwmQ1prcB/0V8JdsQdAUFnPvqZu3QZ0gc=;
        b=AWrr/uOQepwRKsvZ64S9t5v+Huoff2S7P77TDUp9G4xDySQ25IPwj+YYYXfS1wHgD+
         CeKIePKPCFBMEKa8LQlQ4ImJqYtJIGlUEKHWrpm7Ow2kVp2JueQvNx3IodU+S6Ad+pEU
         nGTOANss0TM3t2l6O15cKhb1zdcxotGj/hJRjhKDahyDzxzHoD3eu1AWclRc7Sr57sgo
         b6XtJLUKXZ2rKHWG4w8KmL0Dinip1bbZuKCclNRbNNL2VejAja8LEkJoHOvjL/Tl3Np9
         LY8LVDp3LBBtsBxkc2RBwhT1us+/mHZOujlNFoUoWt0Gk7pv5S0cF/vV5HHT4WE+YuXM
         vPyg==
X-Forwarded-Encrypted: i=1; AL+hErH12FtIrXUOAj/WRnYKySTdqJnyl0aQAquYjEB3l20rTFR9PXNbf6R2XbeyAEjpEpiJxXuWs8JDKWIRnLc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmTdlsBm3nk4MjKq4ja13c6N89pfVeJYiWPV7tEggdX1ysDuMe
	GRooJC/o30lDzU8yZybaGOlqJEv/UTEmXKBjb69XUF3jCPYjt1WeW9Iynm9+jWnVZfXD4Tg8TVk
	xgEA6foKUTaNgEujNJea8XOegOfbVrl8=
X-Gm-Gg: AZFdTZdsA4iLc1HdXPMpGvkAk6sNrOpluhOngvfi6lqZMvP2JOngNUT/+0CQQANqfmm
	BKWz9l66HtT3LNREsLs7XvjYH6UrOiahfTq0SMQBefBDkepCdDmy592mS8ww+2TgpxkjOKvj97O
	E4HsDQvAj+ar0hXfh5OAE+SW0ol+VKTys/jTI+6JhcqCmGflaZ6vVO/AVZFW28zVYewwkV9YBky
	3CyPxdnzUqLqQVHVEM3r/4meMRFM3d3ivwqwhzoOnRrOGHmFGK9lYEzi29r/aUB0P5q8xbLsRuE
	lQtGyLU5+LkWsP9Gx5lHlS7U11zpYqQVmVf1BJsoPNxZ5A0+MvNjajbplEN1OvNh5rYsDkPf5Ew
	6o9u9S0Af6fjzO3XBAj/y7SIR+Tz5be2g1cRIhedXnsSAr/CxaQu3dW9g3zQWf7wfVCBejvH5LB
	0V8RS/t7Ikz7msCdzo52tPdSiWI4Hq+iaV
X-Received: by 2002:a05:6512:ba1:b0:5c3:8fd0:4b08 with SMTP id
 2adb3069b0e04-5c55ad8cfb2mr1523714e87.53.1797613944456; Fri, 18 Dec 2026
 09:12:24 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 09:12:23 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: pengshun2007@gmail.com
Date: Fri, 18 Dec 2026 09:12:23 -0800
X-Gm-Features: Aa3M54ryvfS2ZUvmydNns-r_6YbSAOKuxxcFAhszYWt_g1Bm1TDg6Fdq-_7nhxc
Message-ID: <CAAYdFTec8kG5MPD_MsJbkQECGLb8Pc8HqJXptNT3g1jHCMxi_g@mail.gmail.com>
Subject: Re: [PATCH can-next v2 0/4] Add support for the SpacemiT K1 CAN0 controller
To: Liu Changjie <liucj1228@outlook.com>
Cc: mkl@pengutronix.de, mailhol@kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, linux-can@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	spacemit@lists.linux.dev, linux-riscv@lists.infradead.org, dlan@kernel.org, 
	frederic.mahe@cirad.fr
Content-Type: text/plain; charset="UTF-8"

Hi Changjie,

Thanks for the K1 series! I tried the FlexCAN driver from Marc's
flexcan-spacemit branch (3e4f6134a287) on a K3 BS01DCMA. It built
unchanged against the vendor 6.18.3 kernel. All five AP controllers
passed internal loopback tests with Classical CAN and CAN FD, with
and without BRS. I don't have access to an external bus.

I've drafted the K3 binding and DTS patches using spacemit,k1-flexcan
as a fallback. Is anyone else working on this? I'd like to send the
patches once I finish testing.

One thing I couldn't find in the K3 manual is what INT1 does. It lists
both INT0 and INT1 for each controller, but the BSP only uses INT0.
Do you know which events go to INT1, or where that's documented?

Thanks,
Peng Shun

I used Codex to help with testing and patch preparation.

K1 series:
https://lore.kernel.org/r/CH5PR19MB997156F41FAD95AC9CE2D38588AC4C2@CH5PR19MB997156.namprd19.prod.outlook.com
