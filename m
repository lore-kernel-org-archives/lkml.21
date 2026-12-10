Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891406;
	b=Zus9TNRqplu2zbhB73K+M8OWgi4io9qX38CHbXh9FuYxY7HW011ZZ2tQSNlgtF7Czfhx
	 2GFRs7cRk+PkQe4hxrF+3/9pTkZPcmAknVr7PN/h8TK5iCCqKi2a1TKxiMAkwEGsLWbTU
	 l5BsDuduNB50lkfrZizyoFeNXu4/YdaAJBlJ0iWXGbqm7JrO7iwyFlUpfbbzI7KcT9bB2
	 wlmOPQJiS2r2BxfwLELIFMYktjhq9Q37GG+H/vUZiyabNWmkiHu5nnIk0pnpt6HuSj6eG
	 MV6MQnkl8gCOgF0HjJoti7NdSuW5Aq3CVKRUIIWjYs8GcGs0bUDt/UO+8BwH7o5CyKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=bQXK1zU/FLJtWr9GQt73Sl3FAHIIZTDu/iYXOUFuJcw=;
	b=opvXQEAuGUncMrARLsC6+w/ucvbwjmrcW9nHt3bK1mtYupa+Usul55Hijhs+LqDRsVqJ
	 xvkDPyjonPb91ALu5BTN3K57UDOWqX8ZhQ/BE752SvgguKpmiWd11UoNTYuXidrnTLqmu
	 8W1JRz6vmqIlfI3r+kJp1fxQhIWab+41KRkwPbihbSeXEn0jqqpT4TClD3j3df//CSCqE
	 yPJTKEMfssCFxyU2TxltGuAvw2Rn5yR8jyWr0qHQG4jnzjMJPlt7aX4K1VxyQiY5Ae8ix
	 6Vl5Ad61HBe5WFMUE9V15Du6MO3rQMI9ZqSGj5rfJWYPDBYEjJszqH3WbLYqMcd125g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=D1CWLK8t;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B798606A338
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B798606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=D1CWLK8t
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a358881793so1182730f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:30:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796891403; x=1797496203; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bQXK1zU/FLJtWr9GQt73Sl3FAHIIZTDu/iYXOUFuJcw=;
        b=D1CWLK8tmBupj9g+5RyG1OvbvSGFThRzstVZE39hEaOka1cEinPk29YZXVXqbTo/ZE
         0+/XUzbYxab3cMAamoic+PqRf17bFm0dCfWjqp4nVUbc6rX/LLM+YRjm1bQj9n3ve8gU
         SBg7vBEpEot1FYFlenTuEXyy0mzxy1ToNseZnJ+Z3REj/AJWRloVJ/zz4i0XN1HFR8A2
         Z5l6gy4SZWr37S/u2tEblV7BAD0QptIRajuSdrelw359w9YnOu1sXkXF8Bq7SaFF7Sr1
         /hWgNxvsIL7a2w2oHcsaH1tZNgso9E3rhfkLYsAiGpt7hNMGsRjXj0hZQiS1G4XwuRUM
         uAWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891403; x=1797496203;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bQXK1zU/FLJtWr9GQt73Sl3FAHIIZTDu/iYXOUFuJcw=;
        b=IAIwzzCA0WulYhSKdEpn0b9+QDMB7UgitIK9xuKDxnD3/yerFgWxQNA/H+VbSlj/ia
         2B5kiVOxGEnGZWQMHnqyGKQHzDxzXdbI9KEfD1fdJSCUCZoIXDjFyIk421uGfhVFIkHP
         MOcROw1bzTfVbqgyTgEyAWSUC8g5TLePWgFLjMIO20onAhrrsa1HD08qgqRiqTRXiwcs
         mOwTJNdtwn0ZUs4gLmPnMMeOyVOoCQpyPx7WlhWpY/Y5WoK6TD97eOnAvyYy9StF94Xb
         bnyFOzB4r9vvkhQhQB9RmC/iw+Tiqmx3hVdomuGO65pBJ+0j0WHgwI6EO5vEjLFIMX3T
         DNNg==
X-Forwarded-Encrypted: i=1; AL+hErH+N0ulKnsN1fA/QFy43I4Qllujy8XM4D9DCwbtD6htHayU6MMgJOv+lD7Nb/dWDQhc2SFwibskAix3x+k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgjswz/W2Cehs9gN3C/MTLaWJfjFyMS4Je6werbmDZIQeMfzDr
	8fkk3Pk0YAHgeHf/0llxFsaY0BxEH+F78pyaDjv/msyqo+IDzS7P5Dq5baNMUdm79qc=
X-Gm-Gg: AZFdTZfHxZMo/+wVTh4wWlC/4jiVWdttbF6beJ0LHTze38VaESG63UdTVjj4YaAGFi+
	SnSXTEOSeHyS9b5VpZDxm4gWDaEoS/JKZj0daX97R8DQcgBwvb5aHJE8OL4zu7LxBioaHGwl7HN
	YP2eCRFBwjkRdKpV0kBjAv5rGpJ+pJWMp/yPIXs2ruUoUSoGoPUdm8Gj14yLdflLrcZzo7wXhZ4
	a+gFiE0Hzkzkr4rHeyVKhhyYtI2XIXnNeVZGWJt6EdT/mw0k8Bv+RdCTKFq8TWFXLMD+oaTZons
	MYje7yRVR/pVfw+4btEPcWcXCV+WurYZqCMGN7JjzmmkQqEZLTpt6dWxJwt7z7A0T2PppEJGqaP
	e1xwC3VoDtR/Z3kh9l1J8HRnJyKH7NcCxNt5pCtuDKc5fr0HO1z5+VVdMD7YV46BVPHMBE5zVB2
	CiHBn26BsE3G4ws4rTEgNuiKHj6jafTuXrfk62QEk6aqvagOFCcTbPE9vd+Z3/v87odFgGMHlgu
	aLc8ur8FDAg2h6JDD/3GYgoIW/VS3IlqVLiSqzk6kAIGbqU6bylg+alSHlHMCWCnIYPm0HqqcuR
	ZrJdIT0eaG4ZXxP/gNEKZoiZynin5AU8L/UNXhB4EndL3WuKLAOe+nIcCi8yOKivJix3Fz/0bJf
	1PjjREYYYWP72RUOgKDTapDMM3vmMXa5anSQv6ZAyUwE8wkdFqo75+II=
X-Received: by 2002:adf:e008:0:20b0:4a7:a7d2:eb45 with SMTP id ffacd0b85a97d-4e04cf72869mr6533906f8f.44.1796891402178;
        Thu, 10 Dec 2026 00:30:02 -0800 (PST)
Received: from ?IPV6:2a02:842a:9e22:101:46df:f92:fbe9:3a2? (2a02-842a-9e22-0101-46df-0f92-fbe9-03a2.rev.sfr.net. [2a02:842a:9e22:101:46df:f92:fbe9:3a2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm3864025f8f.24.2026.12.10.00.30.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:30:01 -0800 (PST)
Message-ID: <9f41ac88-96b5-45fd-8e79-1831d8fcaad9@baylibre.com>
Date: Thu, 10 Dec 2026 09:30:00 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] dmaengine: ti: cppi41: Fix suspend/resume issues
To: "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>,
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
 Tony Lindgren <tony@atomide.com>, Daniel Mack <zonque@gmail.com>
Cc: dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org,
 "Mendez, Judith" <jm@ti.com>, "Francis, Sebin" <sebin.francis@ti.com>,
 stable@vger.kernel.org
References: <20261103-v7-3-topic-am335lpm-cppi41-v1-0-d7213446c5f5@baylibre.com>
Content-Language: en-US
From: Julien Panis <jpanis@baylibre.com>
In-Reply-To: <20261103-v7-3-topic-am335lpm-cppi41-v1-0-d7213446c5f5@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/3/26 20:37, Markus Schneider-Pargmann (TI) wrote:
> Hi,
>
> there are some issues with cppi41 regarding suspend/resume. This series
> fixes suspend/resume when the device is currently runtime suspended. It
> also fixes an incomplete restore of QMGR_MEMCTRL during resume. To make
> the restore on resume more reliable the last patch unifies the register
> writes for init and resume.
>
> I tested this series with am335x-evm
>
> Best,
> Markus
>
> Signed-off-by: Markus Schneider-Pargmann (TI) <msp@baylibre.com>
> ---
> Markus Schneider-Pargmann (TI) (4):
>        dmaengine: ti: cppi41: Use td_queue to restore DMA_TDFDQ
>        dmaengine: ti: cppi41: Fix register access in suspend_late
>        dmaengine: ti: cppi41: Restore QMGR_MEMCTRL in resume
>        dmaengine: ti: cppi41: Share register setup with resume
>
>   drivers/dma/ti/cppi41.c | 74 ++++++++++++++++++++++++++++---------------------
>   1 file changed, 43 insertions(+), 31 deletions(-)
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261030-v7-3-topic-am335lpm-cppi41-b180a2d62987
>
> Best regards,
> --
> Markus Schneider-Pargmann (TI) <msp@baylibre.com>

Hello all,
Will you (maintainers) have any chance to look at it over the next weeks ?
Julien

