Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050165;
	b=CY4R7lwxFFXmiDZ28n9WOYvzk2PF1L76HeuAewcAEPENgPBvZXBZAfEH8W1ruzM6meAQ
	 CRSNb8V98XLMszsIKHrFOqS6XbEFzRhdGkat/VYZ1/NgWNnvdBjQL3LTgNk9Go11XTQmG
	 f0eAa/AhNnfqfayCvTS5hlcpaPKSfFh0ujC2q8KcFweML+cypxezauoRn5+E8mlRw+1IN
	 kt9xmC1GmWOWeN/F/hLFnb4gx5AYugynMUExTtMQ6aAqOdK2uiV+Oeic2HbRLY8WMlfDw
	 gkJ9Pu6l8hUxjYafg4FDh5PQw0WF30Sl26wl1HtDj8qdWbkh595Yyr3RSawslTUG/aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xgmjk/5ZlrlMqUnxGpfalfxDMGBTLy7GowP4sDLjR7w=;
	b=G1gpRhZlr7FXr+Fu/MR93+7VcFmiOOzGIwl2pyS1esNweQVrRkTDI0LRhI9Zl8CwWK9g
	 cejDCCGEbSMUrENp/rHnBVfr0KYq7BWBpyQKpxEOn5bs43GBylcU3FSuw3hfeiSMK75VN
	 sG0ufveoXNjJcv6+6k7ucz9fzVlxh2Wb0a1ISj0NjKngyW2QOo9hVKyVlLMlPPkuvKjgw
	 +ssH4SePNnJn7PsUiMxMUa0TyNI0XWIDW+pldRK7sHHOGuevujwsrcO94G6CmhfnTTV5w
	 avzJ/axQKvQZxzPHH16WFsQ1aVv+XWAKdfsAmm2E2ZHEqKwnVkk4AKc1cmqLrl70CDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MSXQI46/";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F1ED606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F1ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSXQI46/
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1354902f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:22:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798050164; x=1798654964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xgmjk/5ZlrlMqUnxGpfalfxDMGBTLy7GowP4sDLjR7w=;
        b=MSXQI46/gBsFJ+IVuzH/renIM8oFncR+9TTA+/IQOBRTLZtHvW9SwEMsMtrDV2jGbw
         7/1PjASmrcjD7HAaEmovij8tVWEitlphOyDu04wZIDNfHyumHEG9D50+um8pWZqFmJ3t
         jLoL4v9AEzWdN+JpO1iCzxn6G5dJTfQVvFvbrJk77BJ7eoZsLI9cifchgR32TZOIbhjd
         d4XaS9JosxBiq40FPZfWMiI1IwDw9lAKU92Ze/knrIp1NJDoG6TfEt5VbttyMoCRTtpb
         jVZMRAs72e6BUDbmjTNEUYNIsJka9GqK3RY/JsWIftu7e8oj85Py0rKEsOPr9Vvzqbr4
         +6dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798050164; x=1798654964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xgmjk/5ZlrlMqUnxGpfalfxDMGBTLy7GowP4sDLjR7w=;
        b=as9w0fRIS6UYYXTY6pL9uo9MESJvTXzTdfLGw1pIQf5yFvY7KI4q7hMESCYHRRTofb
         gbyOxKeHCL5lYnooT7+aU1qKVSEJsxgdzBVgghSmaY88yVBgbu+yUoRoA+Hb6+00iAeM
         c1uG9ruMGHrr2yzWzQn8sruFfR2ZJ3YPkNaT9osVgFALmkBTBaXpcBoTzzbpCOW3cIJW
         5LUDRtDskHzH7ppEiJaa+IFMMH/WiaOK01yVl6qE93zzNHPyghQMP0+vfzCTDFw/x97W
         gIfEByzHESk+Seirwk6gmHxel91u35oq3UBPu7juUG+vCNsJxqsNFpaILRJkjj43Tvwr
         6Yjw==
X-Forwarded-Encrypted: i=1; AL+hErHLf39t/zv2x2wZZpSSnZzfIr2VXTjmIMQFvcNn1kEdZuslxpu5+EoexcFULcmgSVESjp8glSbPC3A+Zdc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFF6gsY0ZZk7F91ftTYGsv5JVaqErKv3/o3yWabusiZMbZhmfTJ
	Ry+in+mh/U469PjozE3FPQSShuoRlvCBDhE4BylUKh1hvuuzsZuJY1PO
X-Gm-Gg: AZFdTZecomgi4vXM3SFkD60789h15rZTIem1qg1bQieS9kg0yy1zq3oGrukTxvR8YrR
	igBQwoAtBnvIlvCgTQzPhOjHvPVuvYbT3/vqUWrkPrJjA2aFrD80f9I3wPwlZYuqTPd6e+PTzy1
	q64YTcKDVzQf2VUNECge6ez4rjJERzAk5lDEAGhUidf8wWsaJmnc91k5eXmZj+P2lihgX01RS6S
	VXtK6uxUXSLDFuTAxm8sGar4i9wWpLoLeoh2V3NssXqJxkQCEPTD0Ur+8CNjVsW+vkjgTvZZO8J
	Vi3WgYoudWNHnMcUdkGiPNvBimntM1lLnIeQ/T8l8ON1uT3nSKubV/SENBPJ2/qt1LB+61hEbVQ
	0ZpQMtjozgJ9Cja0GayBt5GYZLMYtVtsHn1TshPq5O3rF713g9XzYf4VVweULLuBpp5c7Ss7lNY
	ig6V39f5GGsIDqC7TxcODF7UY8LbPbP9bEhVTPeQvCp1w76q3aI9MWg9nN4bmcw1McSbevt15dc
	O/DkQ3WXeiG9hauK+U7KR4AR4v16QjPyF6zpQNIEf+CMWDgmWdhflWtjSUjOBYRa231gRCPRpju
	NEKTX3kbeSV5jnJdOGDRjC9R572QWPo9fqyVIx5vEWcAMCBBqXesAmLzSstscKooAp688w8=
X-Received: by 2002:a05:6000:2212:b0:4a6:c3f:9d0e with SMTP id ffacd0b85a97d-4effe7bd457mr13280227f8f.44.1798050163534;
        Wed, 23 Dec 2026 10:22:43 -0800 (PST)
Received: from fedora ([102.210.29.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm27761168f8f.38.2026.12.23.10.22.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 10:22:43 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: John Ogness <john.ogness@linutronix.de>
Cc: Bramuel Barack <bramwelbarack89@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Petr Mladek <pmladek@suse.com>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] serial: touch watchdogs in nbcon write_atomic()
Date: Wed, 23 Dec 2026 21:22:23 +0300
Message-ID: <20261223182225.13668-1-bramwelbarack89@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <87zetyzmyx.fsf@jogness.linutronix.de>
References: <20261220182158.29193-1-bramwelbarack89@gmail.com> <87zetyzmyx.fsf@jogness.linutronix.de>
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

On Mon, Dec 21, 2026 at 06:12:41PM +0100, John Ogness wrote:
> If all write_atomic() implementations are going to include
> touch_nmi_watchdog() at the end, should we perhaps perform this in the
> generic nbcon code instead?

Yes, putting it once in generic nbcon code is much cleaner and covers
any future write_atomic() drivers too.

Should touch_nmi_watchdog() run only after checking !wctxt->outbuf (i.e.,
once we know the record was actually emitted)?

If you and Petr agree, I will send a v2 doing this in kernel/printk/nbcon.c
(and removing the now-redundant call from amba-pl011.c).

Thanks,
Bramuel
