Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517303;
	b=ewkNVCh5/1vl/UDsaeYQgw4eHnTl77Fq+AoH8HT94kRarRyCultE6brZllnxAsBjuXP0
	 3qVljAgTFeJt2X5qfqgEvcuQFI2dfQ4yvK6witEsrGaiCnCwMUstcnlZh+N2D/tKEt9Q3
	 /rhq1UOUO6iP8S09qO3agd3adMaUks7zIX3n2WlK7Hc+zhfQ0fNV0LmwxTT+lGFUycrX2
	 P4KmYokbXjgvCIf5aDLdVA9rKND0ehVXb32ZFFP6ttvPRQXnzoJr43AO1KIF0xk8WdUyO
	 HASXLaRICNYwxidLRSF6AcHzLZZCFzXDEbBJdJXVwsjYNCbBj4obXTCF/8+d4rxwFUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517303;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=iVEWPL6eVtqwMzVjnp8WQRtbBrgDb32rtCrTVSUhWU8=;
	b=vvlzuUmomOma5X5hn1ddUcwUTvz3XTq8AXOFRhGsCO2TWCT2XqA2ULKv80NBP1E6GfCC
	 TL3P46q5bXhmK4ofeLPxwtyoDNytTWFUGyMvaG27yRZXlD8lQJKpvEI1fhI/dH5KIDzx4
	 YLJB6RIAsj7dkX7XLnKoFJb+SDzh9WxEvHpNmSRJvMo1VBtDayW161LGYVWPe5VClk55A
	 iDEVdUHMTKGVamvrPJOmg1tweaZrfdwyF6VMhCAd3OQF0F4y7ZTf+vC2CqNj0rjCiz2ip
	 4znxBtYcDVw2D24sJvdPTdBXZOLPisg0Jlz3ys6U7dlIJkXDWK8PclegMhT9erc7sVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="d3XH/U/B";
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 173D0606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 173D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=d3XH/U/B
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so3780812a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:08:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517302; x=1799122102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iVEWPL6eVtqwMzVjnp8WQRtbBrgDb32rtCrTVSUhWU8=;
        b=TFUpVzBtG2rEZI3GTK559kiiya96UQWvlEWODnu5TF/MvvxZ9D1TNmuM3ED5PAZyKi
         wPCt9UuyHqKnLRypkFU9pQkBqHNODlTUaXaKeyiswpJ/U6xj+dZqP58lF2MQoLg8LPNl
         EcYhMRNI7euel89x15nCaw/BrXDYwviJ3WqSbK4YWcfs6tvn6nzeWjak1Eouz/v0KUpR
         FCiAtFv7l02Vo55iK3IJ+NjKqhIDEBGKhdjF2FxPPTaAidD/3bQX597nxZIg67cIv7Iz
         WlJ3SK/JBQT+4UVHVH17VXlkq2q40bl7WdI3WdPxGwZXrrou3VOlmSnB6wie+ChlqqnG
         Axkw==
X-Forwarded-Encrypted: i=1; AL+hErFqhAxZVC2o3Om+RZ7H6V2MOcyGe2EC4Fyq54tRfw9z2O0X8H+MFmlcJVwhX+TlmPZfInqGrLhSMd8aeP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhVBeu6TZY4UrfKDVzbmlVliSrTP8UsVHP6BxCL5C8RQ/huE/h
	Is63NRQzIdV+e7FBxlD8rXDEcv6ASCIiHxujY/mtqpmc7GPv0ZyFchyFlP7Oq7L2MrHE+GyOQRr
	HtQxCTNAB8teo0/rO21DktIn3QjIA57BTxgVfGvra6wQd13577FHSircEalL+jGAq4b4KH8Sxd+
	iRzyaVCglItFCT3alWoer5F7xGYFg7Fub5SZVZbxDuiWNpJFoggrMTf1IIiPd/4WNqbb+pN2Evw
	ndazZ8s7PKFET9WZUTksa+O
X-Gm-Gg: AZFdTZcEGkdRretTjjlFwtdGHfucckO7h9nTCB/3D//Xp5n5430GV4XSZOTbjVl2obb
	PW18FrsyPt8G8ftrhNWZ2LCauhqORwdIRC4wEsZ0rfrBOOJGtO4/KWKIsb1cEXJEsomftSw9via
	PR6Bp2rNgo9Ps+Wq8RCyoLv43Fl1nDHMCeNvGOxJQjecRr4VTn6nZwnN/hK9ptz5Cqlvr/qh3lL
	/ILNzjHUm2LYuqnCnm0jenn3sbgSJPH7H9tLCLmwhZvEOPulv+I7l2nua+kqrUe52rOwK5btMVM
	ULmXdMV8MyyyOhLJp6P50RHnrVIoGgw1QXBXUgo3UPXtL4CM9GNV+44ER2rZ3B2CwH+h8OOcm4o
	hI0rTOU37WaF2oAWKYldo3eV7AI3DL9PyPQBaWdNn2Bj0nR+7dETB+febPv3/MVONxCoinydZb8
	b3ibW6vky2WT+c6XCeo1WHAcRvmIdL6fB25INyfJTpRYSsGH2EhmY=
X-Received: by 2002:a17:90b:3849:b0:3bb:9967:dda3 with SMTP id 98e67ed59e1d1-3bbbb7dc7f8mr20258109a91.47.1798517302309;
        Mon, 28 Dec 2026 20:08:22 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bbab8b4abcsm16046835a91.6.2026.12.28.20.08.21
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 20:08:22 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-560597c981eso53471801cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:08:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798517301; x=1799122101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iVEWPL6eVtqwMzVjnp8WQRtbBrgDb32rtCrTVSUhWU8=;
        b=d3XH/U/BgtGiUCxguRmvIjF6c2gLZktr/1So8oKQR/W+hpv3Fk1xfl6dq/tbGHiNLw
         Cg5ORVgYPvfXNPPGLOyfXGcUjDmkEuJZ8oBODX9j2hNuPsimWksZCW3XCuP+Hepk7Jjd
         2V6xyh4VSow9MvsIKGl3CnTZbtYlteRI18pdo=
X-Forwarded-Encrypted: i=1; AL+hErF+LBEk5X8hs4cikssJ9BA0jVG+xhqJbNSQhzdoM5DnwBb82Ziy9cRnCjrXLdNN+8O981O+mex/Vxd8r3o=@vger.kernel.org
X-Received: by 2002:a05:622a:4cd:b0:560:81ea:ba0f with SMTP id d75a77b69052e-5608f45e4a5mr407161031cf.14.1798517301263;
        Mon, 28 Dec 2026 20:08:21 -0800 (PST)
X-Received: by 2002:a05:622a:4cd:b0:560:81ea:ba0f with SMTP id d75a77b69052e-5608f45e4a5mr407160741cf.14.1798517300877;
        Mon, 28 Dec 2026 20:08:20 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef40935sm245984966d6.40.2026.12.28.20.08.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:08:20 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: arm64: bcmbca: Add TP-Link Archer AX11000 v1 based on BCM4908
Date: Mon, 28 Dec 2026 20:08:18 -0800
Message-ID: <20261229040818.3480993-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218154217.559880-2-kudzo51@gmail.com>
References: <20261218154217.559880-1-kudzo51@gmail.com> <20261218154217.559880-2-kudzo51@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Florian Fainelli <f.fainelli@gmail.com>

On Fri, 18 Dec 2026 16:42:16 +0100, Kordian Chmielewski <kudzo51@gmail.com> wrote:
> Add the TP-Link Archer AX11000 v1, a router based on the BCM4908.
> 
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree-arm64/next, thanks!
--
Florian
