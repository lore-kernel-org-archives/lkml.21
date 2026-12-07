Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641013;
	b=R0gGOhBJQ4djQL6qehHbItglD307/V67JjgQE8Ye9ULOQMc3OCyIFHZJrSbaOiKIjOqs
	 G66UnNRGiQJa75TTE3379Hpu0Av85vxVCRdj9C2FZspZFji4oz/RwOo8kaZX5cJNHlAGT
	 oddx9c4AHI3fTxSjWy/defTnLeR9cB82BpWfVkYYB+r/ZwgcdkFZi1cgtzme7UFs159NC
	 y+PxobfesmT+8IOt2S6Fr7HM/kJTeh/wLXJaH3CzS+zY9/ouJcRvONYI1sG/a48GF9NWC
	 2hSWXKzT9pwDsXdra/cYXaAg6CRprN8WFuXpO9AdGI3RIwoKdShq+xL7VFKT7N24yTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lWOijF2aFFUp7sJeU0P6sjJt/8Qyc4W95Vax8sxRrD0=;
	b=UGvyR1ylvn/7ZDIQmL9gbFRb0gd1/A+LkVVCvk5WfQpniiJnJwMxwUHarSPcAf3VW9p/
	 EsnzIuEwqRXF5ypHkYC0w2FU3QCz39sSYjS7WWCOCX7yaoADuwX8Sy2FNpdqydtEg7vLs
	 9sP+JCQMFQ9jmBAY1CcoTIacMF9SaYrfAdnxriU9u6dl1LTNqvOJskGEVjdgytXbTP2fn
	 MePOfdLnw45P99LsxX7fFVHDZrPaQAMKjMKIsRdutDXJE+QWv5ZBZ9NmRMfRGx3i0ILoe
	 FLhNOg6m5WX+eibbZ375JYLoyOd9uNL07oRbqfEp02xQtKs+QzMYNW9NX3MMo/i2H4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eVWhTl2w;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC3C606A68D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AC3C606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eVWhTl2w
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a68f888a41so2273465e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:56:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796641012; x=1797245812; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lWOijF2aFFUp7sJeU0P6sjJt/8Qyc4W95Vax8sxRrD0=;
        b=eVWhTl2wgusM/pEkfFEiIWjHKMWYm22cAJzX5/ZFYn5Wv1AX8EyDeR4ReYC5fsGAAo
         hypPko3CxsnaSUKKia7LcxRHah4ofdGw85GrDpftgcieevo8YtN2pq0pRUfNyzTss7uJ
         ExsL2S7qALLMeUnnNLAfTyEnjCJ8bDoHES3/dojxpVhpNY5JQB1Vp4PkI3ZX6mqH0G+W
         JJUTxjn5ZwDzGpCZzBTJXCzUuS5RPnDLBGkOghGU5FTLFNAXWxjidMYaBmGfwkhI3lmz
         DYZq0+hGeEoTOmyFxgoaeYGwsOUEB9R+4b5f94DFhOwIxOpYiOg2PZIq5TpK2dQLLsdk
         q1hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796641012; x=1797245812;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lWOijF2aFFUp7sJeU0P6sjJt/8Qyc4W95Vax8sxRrD0=;
        b=icoaVIEzRxqTf4Cwwsjnu0t2TlvpA9KKgjlcgen5RkZS7pzdF+fwFOpWceMfJAflW9
         epiTywJgTftMCn3rZs4niK++xvOaeAg//HRZJ2fO8gKCMQCyK0+BVVVwqBi/sxqJApOW
         ie/0FftlU7vxuBzSTu7NKahKf3OnJl6odHtqWzDbj+cMalE+aCu8vK0osuEue8Uz6mdB
         HoWm7ObpUnsJj6Wb/+rf15NH4zseimCcsewAVfLWIkyjHk6kJA8Plkh2bXbr9VBiJPq7
         nOZKUI7zsqWmfOWdRG2NbzbfM6pVA52JV3Uc/b+Ruc/jl/UKnONUqg4St/opOwEG+73B
         e+FA==
X-Forwarded-Encrypted: i=1; AL+hErEmg6HZAgiF/h9CJr+DORDbGjGmbuffUyMCPwc2+yntGb9qY1+M5eFVB38usR8+kLmVkwmsW2f6tpvNcEc=@vger.kernel.org
X-Gm-Message-State: APuU4Z91aOFDO52mHIoSpp8ZKzE1AF6YRrvmh4L43wSKG3v1zii7zMg0
	jTjh/7C5ncmquoQ/zrpnh1PsOqt/3IzoczaOiknELfoJIrkHJ7TYaCD1
X-Gm-Gg: AZFdTZe3AfQYznem9c8vaVghaKq2c3KtKvsI3LwA+owzQYvAzKUEMK4+kfX8L1hmpO8
	8umZnm3thZn6LFBPu2KfH4lS9YLDEzZP8Ul6ciso4k3WtkwXMbHjZp6QnWs1ky0sSRYpT+gGOd5
	PEhSWPhiNhfT4mD2oWjf/34056ApkcFBbsMUoyqZUTPYcJh+vNBarfDY+c/QaqV8LfrAKa2lTHp
	0XiTUdVKIcN7EEgTAV9ZKvqefzi8NpWTG9dK/Fe0Y/yC6ct7WEYLQX+NSPk6KAYbF/pNc2T+DLa
	jtHg6eBHu1hEBS1rayA78nlo2haCrPvZQdcCix6hd1TL9y61b+6HabgWBuwsGILsJLi6D9VgrRu
	kZ0qqHZ9SNdCXQK+TsiNQNhocf3ll2tVnWz7QPk/foVT9oikJ7OO2PM8Iz59LuPJoMegwKTNN3X
	7OTo4EB9KEInBHSjbSpNsjQnl4U9vPUUU/AGhglKnZKm6FXOF3vNfDu7xFu+Iq8zDqfIBILTG3Z
	n84LQwFjsYelhKFElRlx7ZkhdksywoVB7KOh7R5U6JcURVcOX79c4y+4vFf07tN18BuWyNhGIhl
	pGKPvRu6ytEY+osbYPYf6ahigf4vZd02akXnmCL7p5TgC20+BH4MwsLqMdaTpMT4Id0=
X-Received: by 2002:a7b:c356:0:b0:4bb:7ad8:99f2 with SMTP id 5b1f17b1804b1-4bbf101f248mr98522545e9.0.1796641011801;
        Mon, 07 Dec 2026 02:56:51 -0800 (PST)
Received: from localhost.localdomain ([193.255.169.14])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm288513545e9.11.2026.12.07.02.56.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 02:56:51 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Valery Borovsky <vebohr@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: rtl2832_sdr: power down on start_streaming() failure
Date: Mon,  7 Dec 2026 13:56:48 +0300
Message-ID: <20261207105649.84315-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207072810.64517-1-ahmetbilalyazicioglu@gmail.com>
References: <20261207072810.64517-1-ahmetbilalyazicioglu@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 07, 2026 at 10:28:10AM +0300, Bilal Yazıcıoğlu wrote:
> Undo the power-up in the error path, in the same order as
> rtl2832_sdr_stop_streaming() does.

The Sashiko review [1] notes that this duplicates the teardown in
rtl2832_sdr_stop_streaming() and suggests a shared helper.

I kept it as a copy on purpose, so the fix stays small for stable. The
two paths are also not identical: stop_streaming() kills the URBs
first, while on the error path rtl2832_sdr_submit_urbs() has already
done that. If you prefer a helper, I can send a v2 or a follow-up
cleanup.

[1] https://sashiko.dev/#/patchset/20261207072810.64517-1-ahmetbilalyazicioglu@gmail.com

Thanks,
Bilal
