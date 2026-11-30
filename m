Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023378;
	b=GC0ZtdpetXnwSUmAJFT3pNA9jHhuvMne6ahECfvuM1QdVm6IPAP75skC9O3vn+JaSqir
	 Ip/z1NVYcKoVIOCCRx5+VNN1dEFJE0+laP5gFingXQL9Js64Km5XD3DkuaCePHxP7dPZF
	 KccNUsWEYoz+PCSVaqGKoPYYZ3M60mAm6yePf4QOuIEBM0c6276NvsQkrUITcHqCd4OK8
	 Fpn29XUzBOF9XekStjzMnpZO+YtJDY7dabyk/UxQ9wS1m+PuFo38aOU4HTFE9+p/tpFY5
	 fvFAFhKu0BmKliF48+nyriiOBdjRdI2auURxLo3DjJHeAIOwS/27bbefu3p3sxuvmKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=oWC4OojZrCRrVJdNR6dGKYOoE133opgRVVcwSWQqwx0=;
	b=s3BOqq86vQQWkHrtTnGjAj/9M2a8Breg5rhR4hgEfW/abG9dahXobqmxQT1gsrkZBP4V
	 m74bWNycoo5bWEzRZ5z0NprluA5yLxTYFUg4WjJjGoxAm3x2OTZi7rGO3uTf69PTwjn47
	 sxMPb4P7/SZpqzWpCVkdE/AreSozoYhRA1blUgwjPUCvJZxFFp1s9mHG8CmK6eB2W3+Y8
	 Y9F2rfZfyclvZ9XycahJp3dxA5AXZ9V8AUKgJoWsRFrwkkrSICeX5+5yEWbpz8aBCwJkq
	 dwI4wEA+kNZU/wqtN5qrn0YE5jKwUb2yT69H597Ig7DpdvaUGYIoGKGLwAeHj87jLZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wp7fqulE;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56870606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:22:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56870606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wp7fqulE
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b3b4944a0eso7244107c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:22:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796023377; x=1796628177; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oWC4OojZrCRrVJdNR6dGKYOoE133opgRVVcwSWQqwx0=;
        b=Wp7fqulETgnJvtJjW2bH6c5Tx1+QrQhKbYHAOJ7QTzyGRNV1S1f3NM3q3RT0XsrVSf
         R9ra6+Drj/AE6qa2siZWBfT+BZk4HdxTrcbDqRBtFeO1D3SkFP5h94khO5QKoKavBnId
         zKHslPHECsQUI+8gUN1/V2hFfMJiq8kAAQwfO52P/HPnf/mhNA+BqKcsDKS7yIojfPU9
         WkE1eHtUoTjyRzm3lTBySxorn/pslcJuv1nwdohY91w/o4zfuR4sLn/w74/4ly7t9Klr
         9/PFneI1C7t13rfINTgOt0BPb8bknEL7PVm2G22QjWpgCtwITvnKEU+ZrQgBr060W1dU
         Txkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796023377; x=1796628177;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oWC4OojZrCRrVJdNR6dGKYOoE133opgRVVcwSWQqwx0=;
        b=bETSPmenMGMaZSa4qPXRsDGgvXhW8z+XHmQlGEHMfexFw5PyzHE1OtTMyb+gzUe2SD
         6EO5nbfermOfcCIjMuJdEUipfSYYQ9+LiAGiRLPOfRCF8bex76Z6z5fYYq7ObZjjOpGL
         BhB6why349VarGUYiXtjAhvoVu6mGtM4WqAKocDPCfEm8m6B052ejwQCzCXE+CMpusQh
         uEJBS08xizpgYPEPlepkEJ4juxKxeAG6AWV08YsEozpiuZ3ysy8eOlpHQG6D3SZdMR5y
         7xD7D9yPDo7Hb6fuQfaY6UDbvzJUJclmK6xBTw1CkrMMnIT+QH3vKthhy492HFligfln
         eMAA==
X-Forwarded-Encrypted: i=1; AL+hErEDx+EqKhGOqfqC7NRATU9jJW1/Ef5WHqMQ2sNsYIcaFZZ8ptkX1jQCgFKPGr2C7T6QziFOg+NdvZnw9fU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sX5LuE0Roq5hXXYNy8UXqrAp2/NWjPdm0dza0VMbrzqFyubYt
	jnGW+HLxlH2tWcPiHxkasQttNA1DBLSqllogzDHw3yDLqv34GKlmlENgCVUa/Zam
X-Gm-Gg: AZFdTZccUGJVJ1my6S1FCwmHmIAFxP/JOtUcb3X+u4Mp/m2ptEwrhhLFgKJa70r2ZIB
	/Wues72j/BZuTCRx+P/65tu80q7+UnfPJlrI70tEycT1FOEL+UzUbgtkpt0JwIbD+oxPlTp1Wpa
	ByPBTGJ4r0jV3SA3/Kuqi077HM1dHZdebg/AXdIEuhbFaDoYV+Itu2bEQ0b6a65j5MlyUuJS9I3
	V47FEsS14yzfulN/YgfN8vTZA0h3XKTjKfOzEwyzIZkzSkqakcVdQf+QmyhDCVrkHafq0vxakI2
	yPCR8Vrm1hMQ6LsFBMbm6ywpRpyL/mmPlp9IkV5PodGlb7HdAurySSEbM1nCDsGrjveaaNo951m
	qX9jafCyfXoFx43XfAg7VLqjYYWxSnL4duigfWB+yKoAOKK0no9Cmcrp2kDa9dLFTPTbZt6T17F
	NJ3CpFkyOhs5pq5Pkw6pnVv4HjA3KPaLN7wQ5CCdOfmnPXKIhye9VIdgaLQb8KxnCGnXQsjqdTt
	yToHf0NfH3qIwpMdSreTrwBdDGjrGQqKFhog36mho6lD21OS3ErxZZ7a9/Ek/RFnNjNK45Vto2D
	5EXCmP2JfiO398hgWzFueHSSE7uTOfK8OjtMa+syJ3qlmeStUnBUTWF1wjaI/r9mrzXIgcGw8om
	BULUjn5JthA==
X-Received: by 2002:a05:7022:ea8a:b0:1b5:3819:f8a with SMTP id a92af1059eb24-1b5569050demr31002026c88.38.1796023377334;
        Sun, 29 Nov 2026 23:22:57 -0800 (PST)
Received: from ?IPV6:2607:f598:b3da:290:d166:e547:104c:84c3? ([2607:f598:b3da:290:d166:e547:104c:84c3])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm67694270c88.11.2026.11.29.23.22.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 23:22:57 -0800 (PST)
Message-ID: <8993f1fe-df8a-4ea1-a49d-80bbb4e1bca8@gmail.com>
Date: Sun, 29 Nov 2026 23:22:54 -0800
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
From: Bozhen Peng <bozhenpeng93@gmail.com>
Subject: Re: [PATCH v2] platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO
 HPT
To: Mingyou Chen <qby140326@gmail.com>
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, W_Armin@gmx.de,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 platform-driver-x86@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <0da43a8c-1755-49fe-b8e2-403489297f06@gmail.com>
 <fb4e0678-3028-463e-8a8c-1b680e40c4ee@gmail.com>
 <8b31251f-cb67-4aef-bd93-d2bd43885be1@gmail.com>
Content-Language: en-US
In-Reply-To: <8b31251f-cb67-4aef-bd93-d2bd43885be1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Mingyou,

> You could refine the patch within the quirks system by adding new quirk
> items.

Thanks for the pointer! I've moved the HPT support to the quirks table
and prepared v3. I'll send it separately and keep you copied.

Thanks,
Bozhen
