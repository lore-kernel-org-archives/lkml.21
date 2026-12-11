Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992409;
	b=jyNdVkFJxMAncQri4vnuNQRBPCqVwBZYBnkZWHYe0LcJV659Ii/7g1BwkxQ8SXeYHN6f
	 uecZz8GaklN6e0flM525iS7MtBEnsC1B2TX6m298dsYAxdDYsOi3ZLYubusCgEUlH1niI
	 TXT/GRlp4IroNct+xgnDa9MiZQms1AXcjmsTgV0QTnFmGnvjEKm50kC15719lt1owNpXl
	 lDOTGu4A7oEo5CO+yKZP6DSljLJO21UyB9Ln95g/8niSyTS7/HDg6lt1MVL2vNE2REXkb
	 ibyFKQTzdg22uCA79TWoBXnHWS5XTgNeFc/0FLWFjjMDuy3cdjkjzk+OsqPrpdK8xQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992409;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=SzJv35HIKH3XWvdvl08MHAsuh745I+PQo6mw+KZJdMc=;
	b=l1g4iXLTcJSX10WsBvBRIIn5wqq/7LUlGvbyfaQrQwH67shE6Vfa1CmvByJ4lRk5EkF2
	 rrbBR7ZrmZfLYO7HPHtSuW00CUIyZLD+el8hhnptOhwUMlQCv+/AywfQo068JaUpgOxWB
	 m3hzKbJ4E6RZObJhXw9lvmHqKE5Wh10ToR6fWFqb3vH98T5QFtu3WLznouOmOVb75TMuG
	 YHuGtYpXpUEC36iYhejJK0jHffYW3KYIj8u6M1lyjTNDJ64EFv3e+vxk/yIQ6tRl4ugeX
	 UDJXRz3oAYAGItuw9GDaKaomZULgmzLhGEIfb3VyBNqy3XzpEtavbSddchtSWyS1ECA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IdSJFyjz;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A59A7606A336
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A59A7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IdSJFyjz
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-389b2887035so870637eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:33:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992408; x=1797597208;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SzJv35HIKH3XWvdvl08MHAsuh745I+PQo6mw+KZJdMc=;
        b=sj4iHnpy2G7rOdkHKX5xX4K7k0Yoo2lQ12KtNMnGK0G1HuVqbjTfUcl0+Grb1E7tS4
         bOjHvsNB0dLFFcYovcbCnsr/qqJEdaM0Q7ll7b34/GC6vAQA2LXpEIJ3HpScyhKHbgvw
         BhxmAhcGxeXr/Qw/1bURhB32CdX07XtHM7dRPoFwYQoEmZwAX8OXS7ZVBG+TZY1bWvco
         +EekumWnxqcALYtJ/t4JxJabniipdhm+lU/dtqzWwSmPQByRKOORfKPgZZh+3uqUlwgP
         gMF99DCDrGm9/hwB7BeQTnjoUqelldJOlkOyyPWvchNrEcVRoWGEEQgm3AqEodPXWJEW
         fVKw==
X-Forwarded-Encrypted: i=1; AL+hErFZQ3r/SsrPYYO8XkqTySfGLdzHzb70gI50IUtTEpqbgBCrV68QlmhBog8f1vikv5EBSEQzYBAGX+UQgEg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA0WrIMjt7DLKXqiMniqDK8+gcUadSyVTSHWXzdJk5km+OF5d2
	oLBhbyzl6BRTrnd1nEaDbFJopO61UYiRGu4hwEw/SYYQd+AESp6s4ndtyUW/y7ES/wSnqVUBoh3
	uxeCorX7wzVUleC5EoHjzm3atlslWNhFm5O8AOheYU4kZ7lMpFFhlil/agvXOE6EzlqDfkbyFBs
	wvqy6qf7Gwjo8nAxnBcvKViEGaTIiVVK/ecIvZsuIIl6H7bGGwVBByxZZWy2IKwYf0DHmP88f1r
	J7xlYSkJX3+PBr698Zdzzj4iA==
X-Gm-Gg: AZFdTZcA9+sgFVuuALYB1r+OQGMn/pKeVW2oEheBdLbdb9TGfX/XEl9ON/QSaHkUUK7
	XmUcXRhiIboIVMLMrfFjdXrtSkHOCG6gnAKR8YmgW27E5UMviufBFYkBFE5O8F0BnAD3lW94B4V
	5j74dzv3RM6ptDUlyZY6NH79FXbRDxEPr3kVZlykTAtAcfhTfStDp7gXkJHyXVkC856ZGv5fkBz
	8Li71mrrTJu4hTbv6RPV9TUT0XnaC+V43CVF7sF3vf7Kgod7rAnRNI6gxKiGnCaY3abCIc7Uoei
	otbJjoSSOcPCGPY5v8bm7mVRpHLnuQW0LHhN8DbE6uU5rqgJtyjZ6ZCfmlv1a51mJrWLIVfbvif
	3OL+uOYDXYHfg2wddtYjTtXhSE4HkLG55hRm95tvOvjZjbvUzWhQm6rkiQEhoBu43V78zVu9qFh
	YHlXhFmmWimf73HYBHzlpNGHbSeYKUXxdf7sIWLZRwEX3v4dGasg==
X-Received: by 2002:a05:7301:168d:b0:389:aaa4:e87d with SMTP id 5a478bee46e88-389e3695771mr2337837eec.37.1796992407428;
        Fri, 11 Dec 2026 04:33:27 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389e77666fesm173043eec.6.2026.12.11.04.33.26
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:33:27 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-384c78aa0dbso1018996eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:33:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796992406; x=1797597206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SzJv35HIKH3XWvdvl08MHAsuh745I+PQo6mw+KZJdMc=;
        b=IdSJFyjz8SxuBLI8N3Y4RlFPKfl0m+wYEN/xS6RgQd79LLC8C0u2XjenXxTJGqJdXs
         nb22udAmkw8o82xRW8hciYEENhTeD10OxIJI3s8L4EtjS3q1dmqp1VCa1JDh06RMBnWj
         xYw4wtjc4uh1+r3xeALAxC0K6L7/ZHm3HRURk=
X-Forwarded-Encrypted: i=1; AL+hErELdJv8JFOFtjA6wEWyE2O6Lrcu0+Kg0pe7mP1BC4oP2beEMArxWrgjXuN8piiaOuabVKajMTWDCOoC7O8=@vger.kernel.org
X-Received: by 2002:a05:7301:4184:b0:387:43db:4d5 with SMTP id 5a478bee46e88-389e34ca79bmr2670565eec.2.1796992405671;
        Fri, 11 Dec 2026 04:33:25 -0800 (PST)
X-Received: by 2002:a05:7301:4184:b0:387:43db:4d5 with SMTP id 5a478bee46e88-389e34ca79bmr2670529eec.2.1796992405010;
        Fri, 11 Dec 2026 04:33:25 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773db38sm5522551eec.6.2026.12.11.04.33.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:33:24 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Kordian Chmielewski <kudzo51@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2] wifi: brcmfmac: delete the flowrings of an AP that stops or goes down
Date: Fri, 11 Dec 2026 13:33:19 +0100
Message-ID: <20261211123319.1705196-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261116124935.685189-1-kudzo51@gmail.com>
References: <20261116124935.685189-1-kudzo51@gmail.com>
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

On Mon, 16 Nov 2026 13:49:35 +0100, Kordian Chmielewski <kudzo51@gmail.com> wrote:
> Do the same, and delete them in brcmf_cfg80211_stop_ap() after
> BRCMF_C_DOWN: brcmf_flowring_delete_peer() without a peer now deletes
> every ring of the interface.
>
> Fixes: 9a1bb60250d2 ("brcmfmac: Adding msgbuf protocol.")
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---

[...]

>  .../broadcom/brcm80211/brcmfmac/cfg80211.c        | 15 ++++++++++++++-
>  .../broadcom/brcm80211/brcmfmac/flowring.c        |  5 +++--
>  2 files changed, 17 insertions(+), 3 deletions(-)

[...]

> @@ -5507,6 +5509,10 @@ static int brcmf_cfg80211_stop_ap(struct wiphy *wiphy, struct net_device *ndev,
>  		err = brcmf_fil_cmd_int_set(ifp, BRCMF_C_DOWN, 1);
>  		if (err < 0)
>  			bphy_err(drvr, "BRCMF_C_DOWN error %d\n", err);
> +		/* the BSS goes away, and so do all of its rings: no station
> +		 * deletes the one for broadcast and multicast frames
> +		 */
> +		brcmf_proto_delete_peer(ifp->drvr, ifp->ifidx, NULL);
>  		err = brcmf_fil_cmd_int_set(ifp, BRCMF_C_SET_AP, 0);
>  		if (err < 0)
>  			bphy_err(drvr, "setting AP mode failed %d\n", err);

Keeping the cleanup in stop_ap() makes sense for firmware that may omit
the E_LINK down event. When firmware does report it, this cleanup can
overlap with the one in brcmf_notify_connect_status(). Both paths can
see the same ring in RING_OPEN before either marks it RING_CLOSING and
submit a delete request for it. If both requests complete successfully,
the second completion can free the DMA buffer again.

Please make flowring deletion safe when the two paths overlap. Only one
caller should submit a delete for a given ring, and the ring must remain
valid while either path inspects it.

Regards,
Arend
