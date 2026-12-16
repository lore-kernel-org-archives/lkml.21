Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415958;
	b=whd09WhJdsYR8yKLjHUZGnR/5qYzf/iGBwhVTQcPrV2y4YTAzl/SDpcgpJOfcuqaw4WU
	 i7nUbw+doAcU5LmsKSBUkA9ASpMlHvPXFGfhItalux256x3nhnXt1rUbnMGjwLqyZUtm2
	 ZdJQ717vuX8YeHnaj3s7xr0LwbxEGYHUwQGurNPVYhpjE3EN+FaWsgs+tYu09Zrc3hurw
	 UOV4jUfhU/vIEU1M6j3SryHrgAFh8cRPgcVPQq9lAj/qoEsOzhZztpUx8rmMWeX7Rn9hF
	 5KFG6z+1yIe4DLWO97U4/7KIsgnlrkicRHL6t+RDa/F3J7bA8keeAAefJbhQ75x7cCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415958;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=/LosnQ7W9ty2uOWNcPfAmKIy/JIVn0zz52/Yh5OXqng=;
	b=FkcCOP1LyYcw+y/kZ4JhcmsdupkdSbYGpydmMK6AcSyP02+/Cpbrf0VMsn8DTxv0QP7T
	 DfwQ/9qYXVdpp+z0aXvfpxvEi3KUKFsrzy3HJ7muCRKFuA4SOZ2ggE6qApiEbXufkY9Fm
	 P1kiDF/xAAF5V0fQdJvigOG2Y6C85gznHe9Ht/W4uE+mQoNsAJL8FJoXJY7HPe3kDrMCF
	 eoimQIxgMlQpCLyWp/uJzGUiyDLhuN8Bpb+qT4dyDenim8l+36mKkwYUzYYZcl0qL0DZK
	 0HBFHAcozIy3CrQGg7biWo2XJeuiQ/LCEumIkE2++D7yI4te/U8TFIPHT1na6a4X+2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=P8+Obbzt;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE5A4606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE5A4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=P8+Obbzt
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b9070d53a7so932866a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:12:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415957; x=1798020757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/LosnQ7W9ty2uOWNcPfAmKIy/JIVn0zz52/Yh5OXqng=;
        b=hISnUIgt12jZLgOyNfMKc1py7YYaWcW0NKtt0D7uqPmczSu8HlevPnNGKnYCzQGmtn
         pH5tPDyctHugGfwOtjjn2BMXbBWRFL3yT3GDQT8jl5tyKGQRQ+ubbon4xbzesKf6HQsj
         P7OxmQpM2Qzg6vAuP5aRBcXztAu54wfvDzFSdTdS87a6OQGIM02XDqwunmok1oi6YzuS
         Uitpz+aOXn6yxYLOny1efi/uxoRR0ohdn+rKLquEu53yYPnHuV+bXh3nnK1/aEhJlQ27
         O76Y0qZyTvtEVwOmZ2EJPZz2igHuG0VwocsjmYmNPddNWQ0Ts5AirLn5LxtgfQvJEvPL
         TPYQ==
X-Forwarded-Encrypted: i=1; AL+hErFZD6wp3tNW+YnQ8N7M0zO0dVWy9AwsydQcUfIWHXpEzqoXnRjhW1NQGWnB3lAZ2dWmJZCutPOE8KrhJ08=@vger.kernel.org
X-Gm-Message-State: AB4q+uFO5pq+YbqirHtlmGjbNKEVrkQd0m7pONaCC0zay6XpbHqcWf2j
	o32wVlvqlzYEy9m05m7IK5dJwFbo0qwDAHURdrof82uN2JkBOuWY/wcOMzClkc87cJF9DDxWPyU
	pKVBBb09gPMYcPDmvBG5R6SLczFr6hFhp8SzsOA6habplLtI2rfMG0d8/HS7zMHq8xa+D/VF0xn
	EUs4vtleYlXmw4Z48PGMZvcSDbWIVIVf8mR5eqV3XUJMaOwRKpoRk2EklAS70IjIZn550Q1aaEx
	5ifnTKn14tT7aEFJ6QvIww9Mg==
X-Gm-Gg: AZFdTZfeZM3bLdzGrqp3ZCvWO1zCLBIHCBtFbztZT5xbu+hoh45GVBJrLJRDIPMn1bs
	TG6AiEgSU9fEXgJRRpogmCmp6TlpnG4suixlwusLwNdDdVmW5XG0lCFlwLSf2D8toX8bIwbdZTv
	TPhCss2onS9T4lRfA3+wt/kQaEO5lOrMyPVuz8y9Khr/vTqMS7oqEYK2oVQS3jYPJozu9JGuQqO
	DK8wFylOMRCki1uGUqhga/Eti3KzjriHyrJCoOY8ovnXzK6ygQAzKdOC1PGbUEK9zrEdC70dzxs
	tEIgIr8ipPm3KjRm9DJljPimIYEo6o259ogYMIZ4bIjKdQzc91AFXi79sDteKvmfUUx1wi9sDcr
	RH+a0kCHbORDyqZM5o5KoYVOyZsccPM9GS3J9ycgGHcP197D+S8xg3xJ1aagsTAOM8Ftds8oLfQ
	==
X-Received: by 2002:a17:90a:e7d0:b0:3b4:fcba:8c53 with SMTP id 98e67ed59e1d1-3b94c8ce55dmr1475433a91.21.1797415957026;
        Wed, 16 Dec 2026 02:12:37 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b94acc8905sm488137a91.3.2026.12.16.02.12.36
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:12:37 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so2172120eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797415955; x=1798020755; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/LosnQ7W9ty2uOWNcPfAmKIy/JIVn0zz52/Yh5OXqng=;
        b=P8+ObbztNESHoc5CcdIdQdk1kbl+L2qUVkE2W5m+jMHLgQjRxJ/zyAaTiVBApqgXUH
         NpwA5swU1lH93AyjRbjyGPFWnS2OtsTM3IrheefuC+fUv74XKGd5EpWvtweo/sAw9JeI
         +h0TgEB0PHybp/s4cVeVQU8VyUegtF9o99zTA=
X-Forwarded-Encrypted: i=1; AL+hErEjRFUrfOgdoV32G6F9VwtSA0l9CQj0ZLrqL9BuxWm7UgY2eVyKzOZ0TuBFNKJ1ztty74UxrLJwVpX6IR8=@vger.kernel.org
X-Received: by 2002:a05:7300:7256:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38a577bc782mr2191857eec.22.1797415954944;
        Wed, 16 Dec 2026 02:12:34 -0800 (PST)
X-Received: by 2002:a05:7300:7256:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38a577bc782mr2191815eec.22.1797415954256;
        Wed, 16 Dec 2026 02:12:34 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a9308esm10758931eec.28.2026.12.16.02.12.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:12:33 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Kordian Chmielewski <kudzo51@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next v3 1/2] wifi: brcmfmac: let only one caller delete a flowring
Date: Wed, 16 Dec 2026 11:12:27 +0100
Message-ID: <20261216101228.1677134-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215144412.31778-2-kudzo51@gmail.com>
References: <20261215144412.31778-2-kudzo51@gmail.com>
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

On Tue, 15 Dec 2026 15:44:11 +0100, Kordian Chmielewski wrote:
> Add a lock for hash[] and rings[]. A ring is added and taken away under
> it, and the callers that delete rings find an open ring and claim it
> under it in one step, with a new flag.

[...]

> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmfmac/flowring.c    | 75 +++++++++++++++----
>  .../broadcom/brcm80211/brcmfmac/flowring.h    |  5 ++
>  2 files changed, 64 insertions(+), 16 deletions(-)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
