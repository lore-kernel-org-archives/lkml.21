Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517323;
	b=xUd4c6qg8psJZIZ8EWdcWRhHEgfwFHyFG/GeYtafSd3z8uop1BE89cHPFfrhdv43T2L3
	 qxu6N0r6WL9tF/z+waTUvey/W20cUfxqmtIc5Uuwup1/MZwg0RoGflkbw6xlXZimfcIhE
	 dgxHN+kjEVlTVx6yAZXWvdwV1w/yhqhKavsMB+1WMdIG24OXn2oovYyiajuD0DXWiC7kL
	 qZ98kQoI9VgPywsWh+clC9/eZqLBs9A29qLbYWwE6NsjnAob0i8+Vpsun0NG41DQx33L5
	 XxedjpymoX2XfkkE8zLjmYmv0wvskfd7JyK9qI5/FRWPqPUC4BOmrJxQxb1Latye8PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517323;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=UfZkDVt8QSr8s3JnKJIgscSF0GQ2UeBCgw6HavwWlX0=;
	b=IssmxX4BEksl2VGHkv6LUv3YbTlLLtKJeRQqC5F2UoGEJ0Fbc4eW4GmQ8q8rr0PAyQ2X
	 xgkgCXeYCtp1OdC0gOmDMgxjSOaEdXyzxENxaDdD0HUPtQCclMuwiFbM0uYCA6QFt96t2
	 vWjEKbIzYpaLBbN1EqIl/0LQYZehWiyXXYGR9Awv34d6XwTKNJ4xdsgak4bwuebpkF6fx
	 2gMI78znTgaffOeQ3iInvhRPUafTA8XiSbd9td5FfRPa6AAYo9ZT4mTbKe0gOYrlGLiiB
	 e7g7m6YdmbojTLLoWpGxSY23EuNNN/ySDyazPdQ4QZEcaj1lU3HZ6rGAqvbI3zttw4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="EGGLt/4U";
	arc=none smtp.remote-ip=209.85.210.226
Received: from mail-pf1-f226.google.com (mail-pf1-f226.google.com [209.85.210.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20DFC606A69B
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20DFC606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EGGLt/4U
Received: by mail-pf1-f226.google.com with SMTP id d2e1a72fcca58-8f2468a852dso2490702b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:08:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517321; x=1799122121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UfZkDVt8QSr8s3JnKJIgscSF0GQ2UeBCgw6HavwWlX0=;
        b=FFjgkckotM4tVeRxV1RRlFMZZibBtAZuwHZKQYdQsyvkjWsXdL+K5atpW5t8Zm5/Ee
         sookZ3Hg8VgpBLg+Kam7gUn/4ooacHHy82WyWgYFc7m5cxDBbo1S1rA9oidlQWic6zZK
         zk9JU+brSmf2GeJLv7HPVeqmacCa6kMtyUb2H8S7XIjUPfUdUW2jr+0kGk6UM6u7ETUu
         67bUuDVGrHZSCoP/ZuUjjfk+To04OPZHooxKHfAPP1SwgTfI0YYBUmDOJ47bUyjewagk
         LDFZb/K7gUzc8Dv59HqOLInbkypsSNJ0LunMd3A2FlGmou/sLRXLj3uvD+VCXbi4Q+9V
         V+TA==
X-Forwarded-Encrypted: i=1; AL+hErG+TAlWTmtYOhbBXcZfRXeEMpBdx/24WV5ivkJr3fqrutN3Vof5dAOrm/gsR0X6zWCxp7bIM/qRr29y8RE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuy0M4M08hd17vdcFbY55VPYfT/uzUBBmMx/h0CWYPFcz6Evdn
	70CCBuX/Moydrb1M6m7ooGd5cIqEv8BUNpJwFVLbSMYI1durhTzEwpQdxYvrEIpGq/WAAEoAaVr
	BNhhNKx65hxSVeaFH+fbDtW02Ukxb55lvjZ30oAlcwKzuh8DY2MLFfzbdvUJ6gtig9rm0bnKjlm
	fK7Y164CVVIhSsHdU7X+mTG0ucIn7HiKJByIpzWzZQeKKUq+rkvkqEIhtSqzctElqjPwDQwdWkb
	onxCbLpFh4l8mp6Gltk/gDi
X-Gm-Gg: AZFdTZef/IGnCqsQdqDZDNm0meNxVzFret2reXaqG9jHYuSymGwIhpo6fA+9vL63CBg
	XNzhlQU0n5Eisn/dO9/ZthcA7VPFMc9eBsLukDmxBvfLTJ/nbxFCn86S7YwB8mZvJ2B9jlRIz/e
	XObqdKStb4KbJLR6/VOHzu8c3UnaoQMgxsbZNYF6MGS7UFTofSDiczSwIEVNvt1cDAM4Pp0PocS
	NTvuiHZPMygRstfSOKATFljNWizcZg1EKBk3Tnhn0u/v+6YU1VA93cMvpBQIb63XUvgzlxsZ7Oc
	BRbyQUPstR6CaYNadtBnUYHcd+9chcWmBiYxJjRuVKJerUOJOvxQ3TCqDitkzvTqPq91zByVpyq
	zO0F2SrywbTN6Kk21tCLM6pyepgRXnJoe67pw36WLhlwL55segJO1+ZG6v/YMXGS9UZm8VnhgX5
	ajkknJavfXomLmXNQbIwhtn1WLklM9mpLZ9cyY5XMzmPyBpoOVLaQJ1w==
X-Received: by 2002:a17:90b:442d:b0:3b9:5ed3:f549 with SMTP id 98e67ed59e1d1-3bbbaea03e0mr18139113a91.5.1798517321409;
        Mon, 28 Dec 2026 20:08:41 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b6ffc46fsm21014073a91.1.2026.12.28.20.08.40
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 20:08:41 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f72c98ec39so58951805ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:08:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798517320; x=1799122120; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UfZkDVt8QSr8s3JnKJIgscSF0GQ2UeBCgw6HavwWlX0=;
        b=EGGLt/4UitKuRJ6XeVIZ+7cia8KIYtRC2qKGhO7qE+sr6ahZmKwRs1DwH6WJxgZTiN
         k9/YBLI6r5STLsEZ6zcggz0uEBmdVD0aIN5YxKwCTdkGariiYu/GhNbjBKKCLtV8+cDV
         VRzTtF5BB+og6AdRx7v6IGPwoYm5+w5l3wXMs=
X-Forwarded-Encrypted: i=1; AL+hErHVuV4IThWd4tL2ajeScMYqAU0aXz1c22e0xd3HsCDcfabq7tFzjGsCw1s/iTCQSwg1PZq2DpLk9q9Tw/E=@vger.kernel.org
X-Received: by 2002:a17:903:46c8:b0:2e9:64b9:a330 with SMTP id d9443c01a7336-2f7722fcce8mr193894195ad.11.1798517319813;
        Mon, 28 Dec 2026 20:08:39 -0800 (PST)
X-Received: by 2002:a17:903:46c8:b0:2e9:64b9:a330 with SMTP id d9443c01a7336-2f7722fcce8mr193894095ad.11.1798517319344;
        Mon, 28 Dec 2026 20:08:39 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm21341771b3a.30.2026.12.28.20.08.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:08:38 -0800 (PST)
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
Subject: Re: [PATCH 2/2] arm64: dts: broadcom: bcmbca: bcm4908: Add DT for TP-Link Archer AX11000 v1
Date: Mon, 28 Dec 2026 20:08:37 -0800
Message-ID: <20261229040837.3481129-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218154217.559880-3-kudzo51@gmail.com>
References: <20261218154217.559880-1-kudzo51@gmail.com> <20261218154217.559880-3-kudzo51@gmail.com>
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

On Fri, 18 Dec 2026 16:42:17 +0100, Kordian Chmielewski <kudzo51@gmail.com> wrote:
> The TP-Link Archer AX11000 v1 is a router based on the BCM4908, with 1 GiB
> of RAM and 512 MiB of NAND. Describe its buttons, its USB ports, the four
> LAN sockets on the SoC's switch, and the bootloader and firmware
> partitions of its NAND.
> 
> As on the Archer AX6000 v1, the case numbers these LAN sockets in the
> opposite order to the switch ports: socket 1 is port 3.
> 
> Port 7 of the switch is left out for the same reason as on the
> AX6000 v1: the crossbar can connect it to the SerDes, which leads to the
> 2.5G WAN PHY, or to the RGMII pins of the BCM53134, and bcm_sf2 cannot
> route the SerDes yet.
> 
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree-arm64/next, thanks!
--
Florian
