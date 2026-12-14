Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287198;
	b=jEzc8jEZ8gEXIp2o/VQG9+hkNbdhSW1lxE9rXKgHVDmp7pOKibQATHzry75yjgk9yXhG
	 HLe8XaqULf9t9AJ+NAzJ9cX77ud8M7Heh9eyEtPWCQudi+0JPxKx6W3xQEC3ViB2jHX8z
	 gmGfB4QSpgI372EmUOlFxBuHO9UxbLr3R2+TwlIe/bbvBYInsJIvk85Y+k8cDmoSm3H3N
	 tSWlemCoYJKRWmyrl0zb5J8DTkdUBflGY5McRDR5Gu3SsJJqll8wTUD7Q2gchcfKQq8tc
	 cdXwci2yIXyKsEe69XSMvW18cpHn9WEjZEml4OVXDd6jGycdNbVgFuASYubx+2qGaJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=NILpHuVBY79S3ng+4hQf/jSUd5VDDgnIxtGEbNjjt/Y=;
	b=fy356n++OJjapeQcRo/VrNzOoAJfjlfzDztHSqOCuePYT9kBQp7PYEXx0Is8pmktXTFm
	 Zdo2PjFOFzrqfJAZvQsh1lBUlFXI+Tsr0+zK18M3/CG++bFSfUqn2GvT9KztL4X7ZSF09
	 dx3bGt/RhpOUD5ftia1kHw/8BG4PEJABqFvc/X+HlCOXr1rJbY+KGHrGI04jPXVDNgs79
	 4tYlMMmkwZdn5JulkFeaW5mWdxk1FqYcFbxb8P5vj72DbkjbpjXTc1ACagLMMDgccjQB+
	 OrxMAB56VyN1EDy4TyGG6qnaVIP78WITv3Q1334SMdL/nI2SWy82UIoekHy4eFqagaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JQTXKvwD;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A30606A321
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24A30606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JQTXKvwD
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so75383eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287197; x=1797891997; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NILpHuVBY79S3ng+4hQf/jSUd5VDDgnIxtGEbNjjt/Y=;
        b=JQTXKvwD9wlofuuQLHPoSWKdNePZyR3sjczDCx5xgqRApN3pc+YbdIFJweyBdXEAgf
         2txaNxDEvKQyPDYjNBLiBMuC9d4/6y/Vq3X5PKv0k7daHFJxusn3fanTZlm5J23zZqaP
         A9xgR5BDiALglPvITT622/izT4MFdiL6NhuXgtKI7/9BsDXMFZOMlW2/BfPl59qvcmJy
         TB1XxfPPo33bXWCUwrUM/ENOCSQJWS1Znos887513na5rdUwJ5MZJh1voZd68Z/7k94U
         cReFygs2ju5VTBD0he+4O6CWJrMka6wl87dSrWywFmblXJQKdMN5ghWBlpUMJ85Aozio
         ORUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287197; x=1797891997;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NILpHuVBY79S3ng+4hQf/jSUd5VDDgnIxtGEbNjjt/Y=;
        b=oVxJrBZN6XgAijAFciYMnonV4aH+xFI1oA2+45q8bkybc7SszUiwAdNaflUmVzR//O
         PtO/1OYR0JtwMWBXrV4oLUF0bkQKIIcjEjB3Kbbq2UEIQLVCKNCp+2JEwyjozVEfyCl2
         F9TBHFPhxy557HrhCiXRoDAopIVKBe0ytImJMkpnq9CTGZUcTzz68ufDNlifNuvx9R7D
         wJrJc8PcRvHS5FI0jeDrQUo8NyZ7LQOQtyq/dWd9dXv1DjiBnt44EvZ6CI5sVId54YPu
         IviGN7pOC+27XBevn8anY+lHypmc8UcM9y+QADdD4+faEPVavSVNmJwFtgb43reKQhOM
         S3qQ==
X-Forwarded-Encrypted: i=1; AL+hErGu/hr4ky28NiGba6sU1LQA+ADAci6cZy0U8jKkBWybeDmyBKSseu1aHrpPVvJp57QYg6eB1t22JAROwws=@vger.kernel.org
X-Gm-Message-State: AB4q+uEC3dx0jy/plzETwX/Z2sXxk3sfXE/+YHPk1HiOKMth+kKqL/An
	ZEBNlcHNM9N+kdSU8Fqb4PDc0/3yb1bEusl4pO1h/LfUNQcsp8Eha4ObkEObSP5KwPTMMdKQ5HP
	R1A==
X-Received: from dybsu24.prod.google.com ([2002:a05:7301:6a18:b0:387:16a9:be02])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2323:b0:36a:31b2:8643
 with SMTP id 5a478bee46e88-38a40b90263mr144730eec.38.1797287196902; Mon, 14
 Dec 2026 14:26:36 -0800 (PST)
Date: Mon, 14 Dec 2026 22:26:34 +0000
In-Reply-To: <20261208191342-mutt-send-email-mst@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208191342-mutt-send-email-mst@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214222634.2471727-1-elkin@google.com>
Subject: Re: [PATCH] virtio_pci: clear vqs[] on error in vp_find_vqs_{msix,intx}()
From: Elkin Cruz <elkin@google.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>, 
	"=?UTF-8?q?Eugenio=20P=C3=A9rez?=" <eperezma@redhat.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	virtualization@lists.linux.dev, llvm@lists.linux.dev, irogers@google.com, 
	linux-kernel@vger.kernel.org, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

On 2026-12-09, Michael S. Tsirkin wrote:
> If a find vqs call fails, no guarantees are made on the contents
> of the vqs array. Just fix virtio can (which is very new)
> instead of this mess in core, please.

Fair enough, please drop this patch. I will send a fix directly for
virtio_can to clear priv->vqs on virtio_find_vqs() failure instead.

Thanks,
Elkin
