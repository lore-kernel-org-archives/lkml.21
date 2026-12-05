Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442936;
	b=KvPqN3WnvdnHVhIM/OxGeEOKF+BissPRBZordBpYBf1cxvnh4W5F3Jj72AAZmXIl63Bb
	 IOJm6LIVk1L5emtbTwPNRlsRA5xTRc6yjZ9yZWEE4tZHHIfBo7R2WNRO24ng04M3QsDDj
	 a/am+JfwsoZ9y6lNzhjTfKI0ergQLRBhC8BoRnWgO+FwKlOPAGs2btx6TvOKYkGEn/VKO
	 lbzVtVQIBgaptW9HxGlTr0A9BhjSP+nT1I/spemFY+c4zy5Cv9VOflPnQklo71bcbr5BZ
	 AmAqotoJq1ylIRsOvRS/D4i+Ffk8Rf6phQ6vW0V9rBHwixDGZa7yr5PHlgjDsVrJEWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442936;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=X075PbeFgkOQ+wZ9nlz//bCgmv8ZmpQAC4DoeuQcW9w=;
	b=0SZd+j1TEJR/YDYb+fo2wG6F3k2gIxhSBQ8LORP/nOVSqSWlLacdjJ8pukm9EVy3QJDN
	 yXT4YKaVW8XfK6/x7V6kA15YbLnIshhmfYkLhukMwbK5HGpdmdcBTDlgJa8BeE4k+tosd
	 m32Vf1xx4uFF6Ajbp7DYWWIdioZv8w4r95QNquwdocyS7uzew7etrixiKV/08o1hgvnTS
	 vSxVY3AOMjXDp9y6NIwAVqvsx0ArPDgrYb+FOxZI9Z03TbQEfbrio6d3M7x/diiqrWaNs
	 64eMDxQxkhN594xQ2lrZw9OZEB2DcvL/dbZ4kMCix3S0QV/oJk09g+B/W/u8raK6nwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WiU9+7NT;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6889606A330
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 03:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6889606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WiU9+7NT
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-38190551625so1927749eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 19:55:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442934; x=1797047734;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X075PbeFgkOQ+wZ9nlz//bCgmv8ZmpQAC4DoeuQcW9w=;
        b=Qcz+xvWjXfI3Jrlu3vgOTiX1VBsYev5kGA9z3+uM9qFY43c8NNIM6ZiO5JsWvGLOau
         erXuANBUXjIV//2pmRCb297wmU5m1ucREypTR95mNLRBmp5qTzh19vjrFP434SCQT9Dt
         4iv2GkXntT1uUbwsAewDdnghLc/yBhJwZmNhtwa35NiG6dYdjNzHNQ+trax5n8NXzRHH
         jCBe9VyHEtRks91AVbtCpg6HjSg8Z79IIFAuAo/tIzc3yY4FLRRzs4Ec98IrvCY2CIsj
         BOo9kVIYPnu9C96xuQn4zf97XXtxDOSy0T/Ej5Fc7q89Xj+cKhuCR6/Go6B7Cajl0ZTd
         MxEQ==
X-Forwarded-Encrypted: i=1; AL+hErHVYf4MzdGqSC82qXoj7gUccowMXNlVBRFIcBFBQt0o1j2L6sbwGQZ+XMh+i/6RbEWS4nnQNR8s1yG/Jp4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFz5PvybGCI8IkNdcnHGwyx+C0yp1Y+nFq3c7lZMcCBbWR8Gchi
	eDaZdN+b/XcGrxDH7gVdXQFto+Bd9hmSZIXq7Y+/mEBgw2u1igvgyWAaYFP8cch7lJGm4YL4HYy
	ZeDmv9IlHGCOMps6IkSYEja6g7kQFmNq7mN3Obxhg6q0ZE1CclxTrTfALU7V2QRS3Pa0QBa0SAV
	NnkWKhhxLo8/KKbmxFChYtEIXRMb00Ie965LqUtgX+ZIkBUEzecNYioM93WYh0HrJoM16ohasrZ
	oNFNYsNkWfV5o2apzoDZOeR
X-Gm-Gg: AZFdTZetQ06J54f3iWlD6VC9ZHGtBRGNJNgjKwtFsBOsblea1NRJfX6l9dvHSxuK+hM
	bc6rYwmLTDL0UMFQ6FkpQLN17MyujNBvNGW4OOTUD3AgstUsR6VzEY6zWtgAymARISH+sFhMyl4
	2GDYwonOTmIrG5c6psTYm/zhzii6dnAlT0c9GQcw3XG2kE8IRjh1FJ56BUKVtCcxIsqACtEnBaW
	hrBvOOpLr54UVH2zlGHCjVVmcqZIaf0Im8kDb8HhQEqJ4IbshWvxqWP1aa3DbBuyEWw+N8HULCj
	+rufmWAPd26b6/OSedFZOa2pW8JMh+ZvJSvh2X6MvXuYC/efPSM9yHCGmAf3iLp0W45nZdPdwqX
	d++qncDUwO+0gqB8jf75Z7gB9ROC3fLiZsR9X/m+T9r3AEmMAv41SuJf2aRt6+1EzbTugeSPiUU
	ROrBynx4+OKXsMdVNshKNUkZDxsyF4NNNI4ERQktnv
X-Received: by 2002:a05:7301:da82:b0:386:b950:6ed with SMTP id 5a478bee46e88-38752229b9fmr3646290eec.38.1796442933577;
        Fri, 04 Dec 2026 19:55:33 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-387521da4f9sm615349eec.17.2026.12.04.19.55.33
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 19:55:33 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93909014c85so281914685a.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 19:55:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796442932; x=1797047732; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X075PbeFgkOQ+wZ9nlz//bCgmv8ZmpQAC4DoeuQcW9w=;
        b=WiU9+7NTmi6IlJGZ5FTyIxMRyOleAihxNyqj5t49E6I6OjytRkWPpDb2LV7m6vNS68
         xo9xc9+qAimBoIyca//aAVhQmCm9Y0V7Na0tr5k1MM5IFsJ1v58gapMEIcWUbnZXHpXl
         8pZdyd/3tk50dJ2EfGZtIrSdOkPkBzdcmtt2Q=
X-Forwarded-Encrypted: i=1; AL+hErH+1ZLzR6uhpcyt7KO7wO7Ekj6aSzqL0DY79a5JXvcd5VcM+Yi8vebBamny62FXgWLtkB+y/YJEv4XihjU=@vger.kernel.org
X-Received: by 2002:a05:620a:2a02:b0:949:5c1d:c9ea with SMTP id af79cd13be357-94a82f250d5mr659593585a.71.1796442932267;
        Fri, 04 Dec 2026 19:55:32 -0800 (PST)
X-Received: by 2002:a05:620a:2a02:b0:949:5c1d:c9ea with SMTP id af79cd13be357-94a82f250d5mr659591085a.71.1796442931890;
        Fri, 04 Dec 2026 19:55:31 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47cbb6sm394593885a.7.2026.12.04.19.55.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:55:31 -0800 (PST)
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
Subject: Re: [PATCH 2/2] arm64: dts: broadcom: bcmbca: bcm4908: Add DT for TP-Link Archer AX6000 v1
Date: Fri,  4 Dec 2026 19:55:29 -0800
Message-ID: <20261205035529.415407-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202100006.157858-3-kudzo51@gmail.com>
References: <20261202100006.157858-1-kudzo51@gmail.com> <20261202100006.157858-3-kudzo51@gmail.com>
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

On Wed,  2 Dec 2026 11:00:06 +0100, Kordian Chmielewski <kudzo51@gmail.com> wrote:
> The TP-Link Archer AX6000 v1 is a router based on the BCM4908, with 1 GiB
> of RAM and 128 MiB of NAND. Describe its buttons, its USB ports, the four
> LAN sockets on the SoC's switch, and the bootloader and firmware
> partitions of its NAND.
> 
> The case numbers these LAN sockets in the opposite order to the switch
> ports: socket 1 is port 3.
> 
> Port 7 of the switch is left out: the crossbar can connect it to the
> SerDes, which leads to the 2.5G WAN PHY, or to the RGMII pins of the
> BCM53134S, and bcm_sf2 cannot route the SerDes yet.
> 
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree-arm64/next, thanks!
--
Florian
