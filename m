Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289314;
	b=qDzD1FlghcF88sE6fYvkA9gFPtLhC5WTRpR+QsiynId2H23X0qJJYv31nPmoKXfgsTTb
	 PBSyInbBTWsu4e1sebmGUGuMf3ZY1Bo/cyXRteiclLoHcJtxhJzRT24F6cLCExIjcDrVh
	 C8lIKX0rWrfRTWp/IWQ7cuDBkb9C5z3PYfcVKR+l5Pyjl8YP+WUMBOn77frkiA0BUa551
	 YJCRK37Cl2UNd7hdVblmmZjsjSdFFrbrLhy0crUBNCNmPLq9fl95lR2bXC1NNC4bhWHdF
	 yR3IV0aOCzRubowjb0P81bBBrPbZ5GSWNA0IpM7zKN4l4Br/HlmWDHeEKClQK8x382Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289314;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=cCjgwuwJzYoXRKl4nv6RmRbrHVCfuOUQLVmFFJKnHMs=;
	b=AhBI0v+70eHKvKIureVqnqEzTLCdg6mfnn8qDgwXnb+yeAdwP5R0vF2/LL5Jp1K08fId
	 biWmzJyIGLlD/e9wiW9zcsXjfvghnOXeDcy/1XVFKB6wRXF1ilwSHdodw25HAPo/lDcGP
	 SSnnhbxLTj5SS/w4ABi3Gyt7QWYTPSZ8lOuQe0I5kw0t/H3uF5Cynsd7QrtzSeKY+yj/Z
	 F67mCw2rIuWD3RwQNvbaKLh0masYyPpBNdjw7o5UDWgmA/8Ax2XZHIIQ8+6PZ9akaayWs
	 N8NpH+hXWjpwRullIQR3aWs3nPhcjFGG80cJrdc6xt+oaXNo2VDRlB7CSNqfoGg7EAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XDOmXJB9;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB82A606A687
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:15:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB82A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XDOmXJB9
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-cdb2dfcca94so6088804a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:15:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289313; x=1796894113;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cCjgwuwJzYoXRKl4nv6RmRbrHVCfuOUQLVmFFJKnHMs=;
        b=qGUikQ0g+m5D/THwBlunL5w94hQo2Yx86lio/MbJcRuQYe+XmuU/OJr6bd35XiXU/z
         sUapHmx6yrCJC+cheVafzyi3tdcU0PFn/0okRPI2+xTvc5RdRFwiyV1e43hemR9MiPGE
         lAZsiwUWAe2UtZa2G3UegbxpyRGpDNGj2MAe/6MerzHa4exm6zabHmSOXQWhpWASg9Sa
         Tj3dbziEbs4uRTqt9VNH63/Yv1CMhuTSKLIKrJ6lK/LPj+5c+FJdVhlaUXE5yJdltRWC
         rUEdXaq9YSVYJ4ElKWVTZ6864eh41z1c6p4Xezxu5EWJTRDnK+KR3zSFbrtAnxO3dz8k
         IVXw==
X-Forwarded-Encrypted: i=1; AL+hErEb2r6yWQO62PeK3hRgovGpZUYI+ejrEdBN5+rfEKySzhdy1lRrqSBgUiVvVhyzjzMGAZSOLbbHFzDy1Y8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ey0PVOsUJNspH+doXaHVOqnh43nJA+F8J4VWz6r37ed3lRW0w
	bqj1oIZZBCEuZfjpEf/p1m0smZ5JExhtDolP2NAHBk901cXcqL9ogGheIpdOPUNaawPmyRTLh+q
	yRCqOYfP9qz9FrCRNgkoy1FrT8psWZdl1r8yJmNl0xEzALXQFlzyVYgaPEb6tES526gBMZAGHmb
	MlrshEDFnSJr6ZsTbdnRApny84U4LJaFe5x5pVG9MFNUY62Yo7dVdq5rqR5KpG8VblfypCKe6IA
	xpM+CWGD1jiQOkoiFeoeuVlJA==
X-Gm-Gg: AZFdTZcqARqSjuXQ57hYfZu9bdJmRZqGYxeJXTv//WfuxH9Y3yoU6uku0KNrd3ya/Am
	YKHX3AdNHLP6DfvEsX/ZXVc8nysKg6Sz/uVPX/sMdM6Azmugn1KpyTBTbMvnX3sp68wZKZP6pX7
	SDrkiefVFUXNWmnEmZnVFtW2gyigg5byHQX/b7NCrALOggX7N7IuE4VrSQxAu7ENzL9cjecDTE2
	96gp9hAfebA1uE4Szgv/oINV317vmeKI0su2fqmrKqxnss5YZNU2btfnxzF7qfoxP9e9Q+IpS9m
	7Qm8fkRFAQcKlhLjyi6hW21dbMkUUivnDzSiOVbnvTwPVwrRXvH7O5w0O00vyr8m9Fl41FjQGLf
	rJyxWCIsKzwGUadtT2gGij8o35nASsJylVpGZMJ8VEGKCECC3zH5NXM8eCQocBOzccrLb+q6VEm
	QXa3cFqVijkxLjPKElRwwwE4FzGlEAajLy8gIUTtxLAA==
X-Received: by 2002:a17:90b:35c3:b0:3b0:9782:8721 with SMTP id 98e67ed59e1d1-3b41c946374mr40004639a91.36.1796289312647;
        Thu, 03 Dec 2026 01:15:12 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c72f63dcsm1511018a91.0.2026.12.03.01.15.12
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:15:12 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d2bde4c78so202243701cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289311; x=1796894111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cCjgwuwJzYoXRKl4nv6RmRbrHVCfuOUQLVmFFJKnHMs=;
        b=XDOmXJB9YihYUmOnHw+hS0K5mEITXsSKh+B6cGbgwQUPmPscFawcrAAauEbVNKQTgz
         yY5ytzdDkUb8m+mooWwnTr0a8ORiVCnvDgnZb41ymL7xSSSZR6ULLwMF71VNpbSwAzHE
         y+IhSN/3iDYKc7QsdOFUH7ELDu/Yxs+WFoCvI=
X-Forwarded-Encrypted: i=1; AL+hErGtxXTENCPvqFSAxcMhpFMF6SXqfKLD9OydC8j15kvsuCExPS7tMArmJym9DjL+mUY9UZh/dA6i5jXJook=@vger.kernel.org
X-Received: by 2002:a05:622a:2283:b0:535:1b18:202 with SMTP id d75a77b69052e-55d769ea03cmr797075991cf.16.1796289311082;
        Thu, 03 Dec 2026 01:15:11 -0800 (PST)
X-Received: by 2002:a05:622a:2283:b0:535:1b18:202 with SMTP id d75a77b69052e-55d769ea03cmr797075371cf.16.1796289310557;
        Thu, 03 Dec 2026 01:15:10 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.15.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:15:09 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 09/11] wifi: brcm80211: move the rate helpers of brcmsmac to brcmutil
Date: Thu,  3 Dec 2026 10:14:44 +0100
Message-ID: <20261203091446.3360602-10-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-10-ragulbaby@gmail.com>
References: <20261127061147.506129-10-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:39 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> Move rate.c to brcmutil in preparation for the new driver.
>
> PHYTYPE_IS() depends on the PHY configuration of brcmsmac, so
> brcmu_rateset_default() compares the PHY types directly, which is the
> same for the N and LCN PHYs that brcmsmac attaches. brcmu_ofdm_rates
> is only used in rate.c and becomes static.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmsmac/Makefile      |   1 -
>  .../broadcom/brcm80211/brcmsmac/ampdu.c       |   2 +-
>  .../broadcom/brcm80211/brcmsmac/main.c        |   2 +-
>  .../broadcom/brcm80211/brcmsmac/pub.h         |  25 +--
>  .../broadcom/brcm80211/brcmsmac/stf.c         |   2 +-
>  .../broadcom/brcm80211/brcmutil/Makefile      |   2 +-
>  .../brcm80211/{brcmsmac => brcmutil}/rate.c   | 142 +++++++++++-------
>  .../{brcmsmac/rate.h => include/brcmu_rate.h} |  38 +++--
>  8 files changed, 118 insertions(+), 96 deletions(-)
>  rename drivers/net/wireless/broadcom/brcm80211/{brcmsmac => brcmutil}/rate.c (85%)
>  rename drivers/net/wireless/broadcom/brcm80211/{brcmsmac/rate.h => include/brcmu_rate.h} (89%)

Besides the move this patch converts CEIL() to DIV_ROUND_UP(), changes
several conditions, makes symbols static and adds exports. Please do the
conversions in brcmsmac before the move so the move is easier to review,
or at least list all of them in the commit message.

The shared header also retains names such as struct brcms_c_rateset,
struct brcms_mcs_info and BRCMS_* rate macros. Please complete the
brcms-to-brcmu naming conversion for the shared API.

[...]

> @@ -7,4 +7,4 @@
>  ccflags-y := -I $(src)/../include
>  
>  obj-$(CONFIG_BRCMUTIL)	+= brcmutil.o
> -brcmutil-objs	= utils.o d11.o
> +brcmutil-objs	= utils.o d11.o rate.o

brcmfmac also selects BRCMUTIL, so brcmfmac-only configurations now carry
rate.o and, after patch 10, band.o without using them. Please make these
objects conditional on a driver that needs the shared helpers.

Regards,
Arend
