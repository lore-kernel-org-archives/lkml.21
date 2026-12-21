Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852840;
	b=zFvIkbwrmxiztINbHzd638ixWs4m8KfghJ4zRhxA8DqU+H+JivtoMRxkSuY8ybZgdnMp
	 DX3B+OWGtQ7BkdPxkmdATidPLCQEPzocYNPNY23ggKkwbrGPjPU6B86+0JTXBNR42NAfR
	 LqIThh++VPh/gmAv7XXd48cCnvIBs13EKwjQ49gCempi67fyvQ5w6+x50sa0WRJwySBtp
	 lpN7DOSwSJA9K7X9cCsdbxwsfhAuUWlGVFWVcCdX8nLdvcQOSsl8UBZIMH1nRKBtgjYpM
	 HxBaaS67kUhj4CatpACZ6wixiPxf8kwBR1tKcvJ7E6opiIcZpHOV6KwSpd2NkG6j/cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852840;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=ZP95XlV4XeuQ/mIMvlIRqXNioCW/TpaT5nmsg8z3cxs=;
	b=oL8EloXHlEH0Z0GPTOseeopSbA3izHjaXKe77eXlNvsj8Hhjx5GFhb7gmCMyv0xe+Cvq
	 lEXa+1OzIxshPdKGMHimSaA7gPru365pvYqevLCJiFRJZmmxDnNBjZ63eJ2OFYdIjyL4w
	 FJZ0+kje77LUHyrJC2MFZ1LQE0Ki16AquOKeA5/Dg3srasT32Zai7oz+2CuoByujGJXPl
	 lmOqyQOs2LcjZvp90ZUufeW8FKd1eI+6OV4Dx2SvEt08rKnDwwrdMR1RnZyOuM2Q5+92G
	 XvDkanwuumaboyXdYiVAupxHpev3gkUQfhIRSUNEpSRStDMfYHeGgS2jy5USpGD5i7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IFmufrq1;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487EF60A2601
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 487EF60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IFmufrq1
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b9c302ec1dso703867a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:34:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852840; x=1798457640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZP95XlV4XeuQ/mIMvlIRqXNioCW/TpaT5nmsg8z3cxs=;
        b=LIuglbP8umrPvdlHOk0iEh1JnA9AEnt3oOoCAe60j/Pwl2bS6QnCuUHco3RhdvxZXJ
         4W4TM+PMQ4oxE3jFOETCME/Y45IaVlCPn9E95D/kVG03hn1GIEoWB1Dy95JPqmg7b+gr
         FOTFdS2fu2LGw44mmbosTAOf2GqYzHit9rydNiRVgke59FiUwykwF47MEba+Lc4KBcp1
         JDkGO+0AWhEq6Yze93rBrUpRRM+VgP/rAxjchw+ot8QY4b6TglYObCZswMkdSVSYQpOm
         XHV+6izetvFnxGeRJ8LTfQW+XIYMy90qd5STB/XkV1w/P0Y1qIC5o1RmpOe8cxx6QCq8
         zSuA==
X-Forwarded-Encrypted: i=1; AL+hErG4QdkGGD3Je4Xk6m61id85EDMKnvHTWmrXPNllKHaSWuUoihOV7IBBU4S5FMj75ffSKizbKytCqyU2ozY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFS2gUmVyNkNL0QTjwVWiXzZFcwyjLrcXYRFajSUDIginxflJ1K
	5AxdB8gJ2f2XIggwtnIi/a1NhDRWBe8HNE8gyZ5el7PybdvfNzlN8VStY51iY3RmiCmaYFXbtPn
	8lfb/hg3egdMrDTRX8L9Tk46LfzPpqK64cS0IkLjPOb5D55KfphwHQQvripAzfDRsWUn2i8swSV
	LBabRbn1o4pYYe6fBZiZ/7SaVZb5Q04gZIsYvvPmzXyb88Cn4PhVIoRS1rVBxZMcjjCJx8Sl/d0
	k2kt6hW+K1ESK1E7TWXkkFvIg==
X-Gm-Gg: AZFdTZdyWreg6GgsLljsKXSOOwEXFXD5wue9V9mE75zAuxKqbAuiTMRU8+jDVzlOTaG
	3V7fbT46E0XR8BE5aNW+6Vi2OcYNMIdyh5tuHlepq78lQ6GpY+rCLcERVql/g9Y6qgJyq6H97gy
	tWmj5bDomDir3dOnh0dJOI5kp9dbpZl1EqRlM5BWeUdEY7cz5SFKo4tIIYfCtpQbQDpNQMojFFr
	iUEhgHkyLivWwxKJQpa02dy/2hsQIwebEHWI6qLGZ3kWPPobv7xiebUlv6G3Y51+E0dFwIizM35
	n0azX3peYPtUdaolVh2bSfCYOuCvY7sR51cBDXUlOjG4adqtESg2PqkOwVmohMEQyL9OcwxCnJD
	gvk+BIHSyCag4W1Cnn4uEih1uWeB4VkcbXA/8IeKMrh/hX7nUJPen1qbuIQQyOt4KNKFRZwINKa
	J6ZJ8vANQpIVf0L4YEvfORQcmcfCzMWuz0jVxVrwpoPD57adrD6DE7
X-Received: by 2002:a17:90a:dfd0:b0:3b9:6131:c2f8 with SMTP id 98e67ed59e1d1-3b9b6a7c3f9mr4878954a91.60.1797852839640;
        Mon, 21 Dec 2026 03:33:59 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b511b522sm4716601a91.6.2026.12.21.03.33.59
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:33:59 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9525571f5ccso437556985a.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:33:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797852838; x=1798457638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZP95XlV4XeuQ/mIMvlIRqXNioCW/TpaT5nmsg8z3cxs=;
        b=IFmufrq1US1iusla7t5h3nYp6RE5p7V9CiZ3Yul9M7rDwDymSKnHUiA4Xn1JZJPl4u
         K9s2aqIbiRbgFIbU0GDlbebMADMPR+WUM8NqXLMw/ENLPL+UQwFOx2AXJ1++aggPATYb
         ntdANT2enGfgi4nHe8n5ZL7FNEU3SPtKtGWjA=
X-Forwarded-Encrypted: i=1; AL+hErFpGFyDC1U+Uc3quMkbY7t6MQ+FHR1Qtv8Iv1BY8H/LO14J1VKw8QL2GK6hFr0e/eYvsn4Ao6/1PMULYOU=@vger.kernel.org
X-Received: by 2002:a05:620a:298b:b0:952:e017:382c with SMTP id af79cd13be357-952e017534dmr904516685a.26.1797852838552;
        Mon, 21 Dec 2026 03:33:58 -0800 (PST)
X-Received: by 2002:a05:620a:298b:b0:952:e017:382c with SMTP id af79cd13be357-952e017534dmr904512985a.26.1797852838142;
        Mon, 21 Dec 2026 03:33:58 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm530054285a.18.2026.12.21.03.33.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:33:57 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	michael.reeves077@gmail.com,
	marcan@marcan.st,
	j@jannau.net,
	asahi@lists.linux.dev,
	sebastian.reichel@collabora.com,
	Soeren Coremans <sorencoremans@gmail.com>,
	Yossef Osman <Yossef.Osman@proton.me>,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next v3 5/5] wifi: brcmfmac: pcie: support inband device wake and deep sleep
Date: Mon, 21 Dec 2026 12:33:45 +0100
Message-ID: <20261221113346.3527575-4-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127173549.29335-6-dev@deq.rocks>
References: <20261127173549.29335-6-dev@deq.rocks>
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

On Fri, 27 Nov 2026 18:35:49 +0100, Andre Eikmeyer wrote:
> On these chips, advertise inband device wake when the firmware supports
> it and the mailbox goes over the control ring. It comes on top of no
> out-of-band device wake, as in Broadcom's DHD driver.

[...]

> Tested-by: Yossef Osman <Yossef.Osman@proton.me>
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> ---
>  .../broadcom/brcm80211/brcmfmac/commonring.c  |  14 +
>  .../broadcom/brcm80211/brcmfmac/commonring.h  |   5 +
>  .../broadcom/brcm80211/brcmfmac/pcie.c        | 295 +++++++++++++++++-
>  3 files changed, 311 insertions(+), 3 deletions(-)

You may add my acknowledgement in v4.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
