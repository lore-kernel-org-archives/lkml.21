Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795966711;
	b=dwctl85FKucpX1qF8GPVEvHtc7lUD4RN3bL+Sam60NAx1H5NSlkQ0GVKZMt0ytP22cvg
	 bNcz8D7zG+n/gvnEJCEQui++JdcB8NWDNJ8kwbfA0iGK2iZYKJq8OzMeYiObszLXcEcRD
	 8WYG4II8txzvvqlNKcAg/qtIwDNyZItpYfKHQKyyr7j/4N5Ga9zMLsz6BvgPAskd5wjQ7
	 mAyqalZ832GeRoBTzO0yw5UD+JE13+Vp9YT1USLuT5HgX6OkeuQgMUsDGLg78zsrj5JkB
	 cSWaxEq6NX6+66VTk3JbI5cAZ1pA9/s13anCbANvbvgk7dLk0ctspSEjgBnpqnqwwSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966711;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=TjnVagC0ob2+AyHObwUjsYBsAE9deDQehUZumaZ8qiY=;
	b=1py3cLXOJYnxNFAoImXQMY/DQXXMec40DEjMtTi25XkO2vH0i9TfahWMn12jwjzKejyL
	 CbW2pJv1WFJdFwyPAXzKOSCwynoiDGFwWbhRD5xSr6rIVcBIqN7KgGPNMa+qF7vVU5KqD
	 s9KTI8V4MhlJ5j2XdZnGUjq4iJ0Q7J/8cWyfrWPPaazTmYuOYPQdIURvYCuUbf1cwpP6B
	 fFCrPhL/zUgjD40XQW7h/HJRrXtmztjBdCHAnWiC7E9R6OyIQu8lVHuts4oy7GVp0XuCz
	 Rdm+Eun6xJHu2c5CmHaQhBk1ofb7G3wHtG8fRmWmneZdlWVdy8Fyktr/GM7IUq4NF6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=OkiRwYFL;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0218606A68F
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:38:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0218606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=OkiRwYFL
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f0213202fdso48832495ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 07:38:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795966709; x=1796571509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TjnVagC0ob2+AyHObwUjsYBsAE9deDQehUZumaZ8qiY=;
        b=qILLtZ1O9A3bFQ4z+7OnG1w7V/7sRFQwKsmSVHHMqogS3d4hn/RjubOH9gCy/G+B9g
         elYaLEswX9AL0IzusmEVUP8KgsgBR0dzO6jjSSq9O9P7Z0Iv3dQ98tpRjk5bn4PAq5JH
         C85v+raG3exUaKn86SlZf5IVa9Bi3mUdr2SHwESQDKr8T5yxTzptwl2qe/zRLZOUkYMx
         6WUvg/AsGNdBAlclCIqCzBpxV839PMaZR+ge9wYp0qPzW7zUt9RAQDZyId9XCO4HUsv6
         xPGjHkV1OyEaxNfO0/BGEk6oWjw+5VnYyAIS6f+K1YU4jFaqWNERfWxyklsaxE5CUcXl
         x+Cg==
X-Forwarded-Encrypted: i=1; AL+hErHhIIRFJvafXrEizWFOlm7TZGzKNmZafzCw7/Tk5Ef+f8yiReMdXSw5v2sf1jOw82OWV5L9WFgs3zQSOOc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lKsy3h6RbzhLSu+JPRrp6y/b4n1m/CWv4lIIzSPoyJvy4BODS
	23kmDWJTbe9ofICbkkU0x/7Jfmds4d7BcknL9VrOCy+aeABAeM4q+cTy5tYzr+wADGZP9WM8i07
	CM3zMMT5AulLvbltDQsDfOC93aYZZdZx/DiKaZp50eepSi6QaCeQchDTLDfGtrs87vHcRMFqo1m
	KebZiDA2XGojWp5iVTZUGKUK4N27xnt9f37waAqzQwZGoa2cIUfsassR0JdcnJ1sAPWz94J33A3
	wim3lyKN9tEY+d1yL2T6EzL5A==
X-Gm-Gg: AZFdTZd23ldNvC3UGJCHibz7+/arjU3cvWn8eqGVVvygjEKon7gdR7z5pcuejuoNKQw
	CNcpg5dwiwJhTAnRd+mExy9hqPnUDMVvIZxRrfTzY1oPnIqmNURkQ7HlZSbusaRqqWGsgpXwz8S
	ZsfIAOpVDwr93levIGxZtcy3AHXz/yQ2rliXh7MUcMSF2yVu3WMwWeujxojQkh38/tNwwZpGKDM
	vSWCRP0YuaCicuw3Q0QrQu9WeYUqPBHFwv+xL9lQHNFIbsuDkczWNUohLVhamRvtWRE9BwMgSO1
	WmwRQd45JF3NQoybvC9lbw4DNLPYG2t5+er6yFIY/JDzK6jX0oGte8Jovo01y4GcppPUJd2DFEO
	7oX9c0q5tDEU4dvZPWMale8Mkm6FDy9ayizVX9iD1x+PLiWBJtU6oe6BdIVw2Y223hD2ztJfKSU
	T4IsTVGVRHETYyhcjrpbuPMwpNRDqQvxn98CHM+DAwpQ==
X-Received: by 2002:a17:90b:2e49:b0:3ac:80dc:f419 with SMTP id 98e67ed59e1d1-3b41c90811fmr29571656a91.25.1795966709236;
        Sun, 29 Nov 2026 07:38:29 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ab582a3sm20321669a91.0.2026.11.29.07.38.27
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 07:38:29 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9212335e257so81868916d6.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 07:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1795966706; x=1796571506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TjnVagC0ob2+AyHObwUjsYBsAE9deDQehUZumaZ8qiY=;
        b=OkiRwYFLXTygndnAeha0P8z/61wIyhOn2nuXyrjmct5gCPyvvZWd+ObcIOcu4rcebp
         LO4cMGVD+UgpeD+bbW5g4dcjPSWPB3K2KkjTuABJ/O/DSBQ3P4rYj4Zp3lSl9qvpZvjq
         doD0of455RZ24zmXtYbQUzsOCmCqfJ/yPMn2A=
X-Forwarded-Encrypted: i=1; AL+hErETJLoWE74DMS36Cu3wFSfOTxMhwVcyDyx1Vq8E4QbVwVHD2SxtB4zUcqwFBVceVpUF3eOomu9kl9dbnKQ=@vger.kernel.org
X-Received: by 2002:a05:6214:3d85:b0:921:3dda:a7a7 with SMTP id 6a1803df08f44-9213ddaa812mr539833426d6.5.1795966706700;
        Sun, 29 Nov 2026 07:38:26 -0800 (PST)
X-Received: by 2002:a05:6214:3d85:b0:921:3dda:a7a7 with SMTP id 6a1803df08f44-9213ddaa812mr539833146d6.5.1795966706352;
        Sun, 29 Nov 2026 07:38:26 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134bfe82dsm268054636d6.0.2026.11.29.07.38.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 07:38:25 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: arend.vanspriel@broadcom.com,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Sasha Finkelstein <k@chaosmail.tech>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Aditya Garg <aditya.garg@linux.dev>,
	Yossef Osman <Yossef.Osman@proton.me>
Subject: Re: [PATCH wireless-next v3 5/6] wifi: brcmfmac: add vendor commands for AWDL
Date: Sun, 29 Nov 2026 16:38:19 +0100
Message-ID: <20261129153819.1017394-2-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127124104.233236-6-dev@deq.rocks>
References: <20261127124104.233236-6-dev@deq.rocks>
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

On Fri, 27 Nov 2026 13:41:03 +0100, Andre Eikmeyer <dev@deq.rocks> wrote:
> AWDL election, peer discovery and services run in user space, the
> firmware carries the AWDL frames and data. Add vendor commands of the
> Broadcom OUI on the primary interface, described in vendor.h:

[...]

> Tested-by: Yossef Osman <Yossef.Osman@proton.me>
> Tested-by: Aditya Garg <aditya.garg@linux.dev>
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> ---
>  .../broadcom/brcm80211/brcmfmac/awdl.c        | 726 +++++++++++++++++-
>  .../broadcom/brcm80211/brcmfmac/awdl.h        |  64 +-
>  .../broadcom/brcm80211/brcmfmac/cfg80211.c    |   5 +-
>  .../broadcom/brcm80211/brcmfmac/feature.c     |   6 +
>  .../broadcom/brcm80211/brcmfmac/feature.h     |   5 +-
>  .../broadcom/brcm80211/brcmfmac/vendor.c      |  82 ++
>  .../broadcom/brcm80211/brcmfmac/vendor.h      |  97 +++
>  7 files changed, 959 insertions(+), 26 deletions(-)

[...]

> +static void brcmf_awdl_remove_work(struct work_struct *work)
> +{
> +	struct brcmf_awdl *awdl = container_of(work, struct brcmf_awdl,
> +					       remove_work);
> +	struct brcmf_pub *drvr = container_of(awdl, struct brcmf_pub, awdl);
> +	bool gone;
> +
> +	rtnl_lock();
> +	wiphy_lock(drvr->wiphy);
> +	/* After a STOP, a suspend or the detach there is nothing left */
> +	spin_lock(&awdl->lock);
> +	gone = awdl->ifp && awdl->fw_removed;
> +	spin_unlock(&awdl->lock);
> +	if (gone && !brcmf_awdl_del(drvr))
> +		brcmf_awdl_send_result(drvr, BRCMF_VNDR_EVTS_AWDL_STOPPED,
> +				       -ENOLINK, NULL);
> +	wiphy_unlock(drvr->wiphy);
> +	rtnl_unlock();
> +}

[...]

> +	if (awdl->op != BRCMF_AWDL_OP_NONE)
> +		return -EBUSY;
> +	if (!awdl->ifp)
> +		return -ENOENT;
> +
> +	spin_lock(&awdl->lock);
> +	awdl->op = BRCMF_AWDL_OP_STOP;
> +	spin_unlock(&awdl->lock);
> +	schedule_work(&awdl->ctrl_work);
> +	return 0;
> +}

After an unsolicited removal sets fw_removed and queues remove_work,
AWDL_STOP can still see ifp and queue ctrl_work. If remove_work gets the
locks first, it sends AWDL_STOPPED(-ENOLINK), then ctrl_work consumes the
accepted STOP and sends a second AWDL_STOPPED(-ENOENT).

The driver state remains safe here, and the two events can be viewed as the
unsolicited removal followed by the result of the accepted STOP. I leave it
to you as I do not know whether user space can handle duplicate STOPPED
events, or whether the pending STOP should be coalesced with the
unsolicited-removal work (have remove_work consume pending STOP).

You may add my acknowledgement in v4.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
