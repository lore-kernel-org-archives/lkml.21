Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798503998;
	b=inDSQyZwAT/GiKZisPGyXobkjUZvwAwW5eficlZLgZPNcYIkPFyRB9QqbHqp96pMIzvB
	 IbYoW5WOe6sCr1e3YHGHk7wc8tJuFWhzMdGq9Wa+DwZpWtUtgQ4T0N2G67+IAyd+5A6kf
	 SkMzdnELiKdu+Lk9XzSc5Hq+ktLB4Np5Y3PYa34nP5HVtxSTlC6zFjTJXUvBAkAZQrwcL
	 Ot3GURem7fuOwfLNLVNcjcj2B2QN+Y1SeggzCpxZnTubOyqrGFOi0IAzNTWkoW+N1p0yz
	 Qw6JxSJXSd7+kbER/uhgQw9wRTp+fbWrNfR0j5GI/afq3VEBOl4m2VYb6AXWG1JZPDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503998;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To:X-DetectorID-Processed;
	bh=Ui5r6nfbJDr8Vvbhak1aTeKnN0E6cY8o8i2CeTSwjrg=;
	b=uRAd776IARAT6TyDa/MxUP+oOiZVgusFQVU+IM+b2BUJMWFWJO35tvbMaYph59+/nKse
	 NW3+sEXhGP3JaQNiWMXq583i208fTjafghOEoxjEHRvznr++iNi0QxCirjCw6cYzRzG7C
	 IulyEDIWirlN02UgwT9MLb0xpotLAQFGqphR/7YB167s5L+Z+EJW3AWl1ahez4ftQ+VON
	 oRjqX3ZPO8PmE9yWPY9GNiMN1XwyDN5gdEpNzxhvcY5R66rmXv8tkhngMoUR3aYA9NCOn
	 2o8nEP5we+0AjqJGs2yIjLc2OrkywqmKnhRWr6cjl76BivuV2dqcSgVRvFG6h3VhfdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="Oa/sndsz";
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE7DB606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE7DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Oa/sndsz
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso2277052a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 16:26:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503997; x=1799108797;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:dkim-signature
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ui5r6nfbJDr8Vvbhak1aTeKnN0E6cY8o8i2CeTSwjrg=;
        b=TwlLYZxW1DYxl7i5DCnRjhOq5vK9Zp2o1EQAmjLZ3WGGa/FyoMwQhZbR5Fud+nAKb4
         z7wc6pZVjBPiCm09WJU1x/9gwoJPDQm1DM72YyNeocIacr0jpXM1Kf43XQ4AkDZ+Fm2d
         poqYZ4XVpksGVyn4wlcXOGJNQ5h7hx2CiSOJh/HzODy69zLs3AfIUE79cPIWj1hISJwT
         fcAuu6orgqTvEUxqNhRgP+Gt3Y9T3Kz+aaUh601IpDf1MCBMUSuRL8fFRXQZPq8Tn6Ku
         G3lc56uYQgteSsS4UvvPxv+cl8ig3uOowfcsv2RVdtXsn4T5KihOUwEU5Ekk72QeXnTT
         QyPA==
X-Forwarded-Encrypted: i=1; AL+hErFOGFjbFikertOIc79K8RV1nLhIUo04cAwQs69dVwSZ/e9dBYWh+b9Kt9qdTw34XXx315Zl5lfUb+BOpZw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRYd78Sztdf1nMQxNzjN2nHAGqZOCnEwXENL3C95Zpfo86J8W4
	On3nWDZdbjXYEdrJnxQPv1ge0xrtxj86iK5s4NDq8VToi3eSo8Xs1re0e62GDw0AqdijR05erXc
	a3+sfka0NUefV1Nuyp9Qu9zectry4S94GFcQi6XS6wV0iNrtOwTGRkpzfXSYog5/dDfTAVTXNBB
	68M6qlB/zPss4bFJM4iG0gUh2+wrCOriy2087jNzL8tbDwDzg2jUBzY8+1uqQ91tEMlwirZ7oFi
	oL4WomOoZahJ6T7pxHSc+E6
X-Gm-Gg: AZFdTZczWtjXXKDTnawwQvjpAtxF8FqZOLmkHPgvVe1guX5JNvE00Pv+X6RdLpju8Rg
	4AobGWX64LlZghMAK46CPTIK4ICY5XmXl5lW/y7/HbrokcsXRwx+/X4L0WNQX5uDX8kaimYjSUS
	CYuyMxgnHqydQVqN+atbMIhX6adKIE/xXNy8N7bcM9/Hvgn9CZJ1DnlUiC3sAlXH9gdoA7wK0U5
	NRcZ2EIop0bX4fd6AF12ELUDFvSHpxiISSaZUhl6HMNHf2ZE8J3jswmaWVk2OsAzUnyG4O7PDKL
	P7Ahe735pnmWo2L30+ipjGfcTl0GJ3pRwBNGnkSqrkmpMRCt5wGDRXXYqc2IbR8vR1pPfqm/K2Q
	9SR526ZUuq95MyrIZi5qYTOd7zZME0rjFTzzYWmmWwKTf2lzv/GUHc3nZpuY7XLt5veVEy2B5du
	prDyQ0ROqysyfliRlYbJjc03yGrQIywo7kqrcMnc5vCoAOdTq0lvg=
X-Received: by 2002:a17:90b:4a4e:b0:3bc:4920:aa9c with SMTP id 98e67ed59e1d1-3bc4920ac5fmr7463702a91.17.1798503996967;
        Mon, 28 Dec 2026 16:26:36 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bc7a442e6asm1987274a91.4.2026.12.28.16.26.36
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 16:26:36 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-56080ba06fbso43045091cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 16:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798503996; x=1799108796; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ui5r6nfbJDr8Vvbhak1aTeKnN0E6cY8o8i2CeTSwjrg=;
        b=Oa/sndszNJCvfylOMs33zkG9qmRgZsN8MF/1/suztyOyMP9CzQmsssILsMzg2CUA+D
         WDXScGsxTMnXwtl8Pe8oeQp3pFYKLLL4+4s+qPARnbSrxW0IdfhyWIcQ3Cf9ugooYINA
         GK1pDF61bEVGRwbun3L7hyYyiniGHMrXP0atc=
X-Forwarded-Encrypted: i=1; AL+hErFwP635VNLb1w2e3ps2HcujntsDdjP9xDumkqYwLOVnf+fkkDwrc/+y2iGenO+jyNRkNwIpcb/00q2Qko8=@vger.kernel.org
X-Received: by 2002:a05:622a:1b87:b0:560:30d5:737f with SMTP id d75a77b69052e-5608f48bd8amr372896831cf.53.1798503995816;
        Mon, 28 Dec 2026 16:26:35 -0800 (PST)
X-Received: by 2002:a05:622a:1b87:b0:560:30d5:737f with SMTP id d75a77b69052e-5608f48bd8amr372896651cf.53.1798503995461;
        Mon, 28 Dec 2026 16:26:35 -0800 (PST)
Received: from localhost ([192.19.50.250])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560971e9d30sm151229811cf.16.2026.12.28.16.26.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 16:26:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 28 Dec 2026 16:29:02 -0800
Message-Id: <DNWSID0MKFTO.3I2DDC58XVJ44@broadcom.com>
Cc: <bcm-kernel-feedback-list@broadcom.com>, <linux-kernel@vger.kernel.org>,
 "Martin Minkus" <martin.minkus@gmail.com>
Subject: Re: [PATCH 0/3] drm/vmwgfx: Don't let the device write into the
 next kernel after a kexec
From: "Maaz Mombasawala <maaz.mombasawala@broadcom.com>"
 <maaz.mombasawala@broadcom.com>
To: "Zack Rusin" <zack.rusin@broadcom.com>,
 <dri-devel@lists.freedesktop.org>
X-Mailer: aerc 0.17.0
References: <20261228224747.1196706-1-zack.rusin@broadcom.com>
In-Reply-To: <20261228224747.1196706-1-zack.rusin@broadcom.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

LGTM!

Sashiko bot brings up some good points, but they can be addressed in follow=
 up patches.

Reviewed-by: Maaz Mombasawala <maaz.mombasawala@broadcom.com>

--=20
Maaz Mombasawala <maaz.mombasawala@broadcom.com>=20

