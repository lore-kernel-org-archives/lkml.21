Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388287;
	b=KHCg/0Q7PwWyeecg4xUUxKIWCBx3rE/osK21wfk99frGET+gVrb0i4/64UkFKY4pxz3n
	 cdVvUUGbEofjyzYkUskD4IFbUJW5P+PJ74NFd/aQsxIbIcm2oIhpWqJINxgWn/djvIOEY
	 Wi+CF9TD0unzL2ZD/jBMEkVmAhqvZabQn8FziBWJEvbi1zy3xn2WJGuoOfk2/C7cWTQGO
	 Ml+carHYQhw0wpqykgb9qI+Od0lbq1IB2/4L0Voiu8mORVSnY4mctjuv1Id9NUVot6OqD
	 q9E6oc+oIUiZcsPRTzwzI0LDCnq8Dqw1K8vRYBRI5GB5n/mpiJ0OAQ2fxulH2fa9LTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388287;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=2VnKzAq9iqEE+dDdc4Ibpx5PkgfzVgOFeBH0LygA/j8=;
	b=i8pv7ti8U3lb75YaHafinoaNDcLB1dPhLMQ4ap7DZcWIGGb6MababULq36+whBBsPWZp
	 /IqPSfu0/R3qSqAEq9fnl+t2DuTKKzjb3nFwru0wgY3dA0yyGDwkfv/O4+MhURuP6fCBj
	 aYwVooO6YduNIpK8OCM7+lit28MsDz1VSwKjagdp1wNAgeMOUM7NZ7w6vNvZD+dyLLUwl
	 4GzdQpzO8gjL9iXnMrAZOIPGniETSOVNWi/FyTRtmR113Z7khQKzo3+XrHQ/jCRNxwJIx
	 7yZp3/wuM2oZp8OpLMQFi0vrXPuZC1Yqp4Q5D8ue/G/LTQzbijZwjVlYtVRg4vplpyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IkZHb3j7;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=INCVXVe2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A60D606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 12:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A60D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IkZHb3j7;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=INCVXVe2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796388286;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=2VnKzAq9iqEE+dDdc4Ibpx5PkgfzVgOFeBH0LygA/j8=;
	b=IkZHb3j7BWt6fiUNgIMXritGL8gLg+vveW5J2/8kP7x/XFOPOS2F4xW2ZwGsv4xmnjre+R
	0iF89k83i4+VkPEdh73ufAYT6UXxpxTVq9co85ymrcQsx7GQRlqvxWAzUiozpJ+XtxJOkj
	9nwD4uPA3zsyF49wIIAsU91n/atC3D8=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-114-Lqt3mQIwOlm7nSrXaqkXNw-1; Fri, 4 Dec 2026 12:44:44 +0000
X-MC-Unique: Lqt3mQIwOlm7nSrXaqkXNw-1
X-Mimecast-MFC-AGG-ID: Lqt3mQIwOlm7nSrXaqkXNw_1796388283
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bbe8f1fe67so6086745e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 04:44:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796388283; x=1796993083; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2VnKzAq9iqEE+dDdc4Ibpx5PkgfzVgOFeBH0LygA/j8=;
        b=INCVXVe2iTeZyhl1j6iyQcBKhAKXQt22Wd/ZZ579dxbeFmJNRcA+8ZvEQVHY/uc9c0
         thoNAHWTxiulfV+BdrSLv4aatp568/QQCGkuR3EWJY8P+9NIadV0Kbmlvwcxjfrkp7Q7
         h6DaRKDsYXMgHgyTbDa7LJ6jj9vGaKRINS7MQM/01pGBJ2u6gmtoNOQcD4ZSPbb9BFLR
         U65EibAnsB6CBcizBfVpo/9jLG2oPYRSAyQkobAWx97mfk1ETe2zFl645hPLjQLvKcPO
         MZJ7Wh9vj0jQCKRrsnLnR7oUxln2Z9q16gDU4ZR5eM/yEo7eSpy73R3xNwR8nW3ZzVHv
         dYHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796388283; x=1796993083;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2VnKzAq9iqEE+dDdc4Ibpx5PkgfzVgOFeBH0LygA/j8=;
        b=RVznDBbOaAfDoR0g4gbppyKy3oIBUjl+wf5yCqGodU3q5mA8lY9+grW8lDzMUHqQFV
         lkV6DWZvCkI/lei+Hvf6F90d0OFyJ0wf/yu+z/hCHXrhT/j7+OcucOy5bilChT9yHOzu
         TZQ46JmDEoyBKJoZgnd2/dLBXBZrUPd15vod1vIvskKZ1cyHYaKA57G6In+GtdHUTL2X
         ERHm0m/kN90o2vprSGxh3hglqZVBkl9JhG6qROtkQvDdLrkcg9rGqGEMWEan00mQZMvL
         i1FMiowXIb0BlXtcyl3d8LI56plyKjjEMj7mga135Np9jBYy4922dbAYZFr0bolnVHCx
         4zDA==
X-Gm-Message-State: APuU4Z8MfCuWQO5Npr6jDQDEBt5kkys6Km+J5xTFqEsbhXQpr5Ynqq8x
	xh9y1gHGNGkPC6d0PA7dTM75hYUTEWGreBFDWgJ7MSK/Lxzjjbq4DAkeO0FYyabDRixyxJ3Y/dq
	BbL+zxHRVif7jPzCEvlSIRAERgix/5zEVY+Ei+aNSdJiIA5kmqh4omHOZudnwtXW4CQ==
X-Gm-Gg: AZFdTZe8xF2MvOZTpgt/F9R48cZpKhpQtkzvnHp8iBCFM/vLwXppOBAaVBy2tYTuBOR
	xhZznXM+zuXkO6YMXvsb+una9e46wlvQPjwigQYB0VeQTnBqwf9udJTj8m+W2VK50k94QwKXH1Y
	kWw6Qi0ZnIcbIR9IbyYAV0cR5HSeqgUqQQDa20hLijj/JE741hRaud3VhJCMqlY/lfcCXqLnEPc
	/HLPevAkShE7mhff0rlQ34+LhkmLCZpomXNfF/iAJ3ohjLcEIw2JDjYZZnh1K9+W++2lYdXgYxz
	AUHvIND/4nlomSN9+oBjLgBR07/dj3sAJ2wTOQuSQsSgoYsS1rrgUY4V2ReqXXRRyN6Jok+aEHV
	J2lbKTktPOCzym4MQZiKv9xOvKuffshictzdJpyJ+NptOlvVr4+wXzYewuClpRurQqvbMaoi5EH
	1gQA==
X-Received: by 2002:a05:600d:82f2:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bbeb8ae149mr37932935e9.20.1796388283609;
        Fri, 04 Dec 2026 04:44:43 -0800 (PST)
X-Received: by 2002:a05:600d:82f2:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bbeb8ae149mr37932485e9.20.1796388283297;
        Fri, 04 Dec 2026 04:44:43 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792dasm153193945e9.5.2026.12.04.04.44.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:44:42 -0800 (PST)
Message-ID: <cfcf0a32a1ad578e8ad090e94eed13f839a35acc.camel@redhat.com>
Subject: Re: [PATCH] rv: Adapt handle racing preemptions in nrp
From: Gabriele Monaco <gmonaco@redhat.com>
To: Andrea Righi <arighi@nvidia.com>
Cc: linux-kernel@vger.kernel.org, Steven Rostedt <rostedt@goodmis.org>, 
 Jonathan Corbet	 <corbet@lwn.net>, Masami Hiramatsu <mhiramat@kernel.org>, 
	linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org, K Prateek
 Nayak	 <kprateek.nayak@amd.com>, Nam Cao <namcao@linutronix.de>
Date: Fri, 04 Dec 2026 13:44:41 +0100
In-Reply-To: <axKV6PhOz7eUZ4z9@gpd4>
References: <20261204080908.129943-1-gmonaco@redhat.com>
	 <axKV6PhOz7eUZ4z9@gpd4>
Autocrypt: addr=gmonaco@redhat.com; prefer-encrypt=mutual;
 keydata=mDMEZuK5YxYJKwYBBAHaRw8BAQdAmJ3dM9Sz6/Hodu33Qrf8QH2bNeNbOikqYtxWFLVm0
 1a0JEdhYnJpZWxlIE1vbmFjbyA8Z21vbmFjb0BrZXJuZWwub3JnPoiZBBMWCgBBFiEEysoR+AuB3R
 Zwp6j270psSVh4TfIFAmjKX2MCGwMFCQWjmoAFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgk
 Q70psSVh4TfIQuAD+JulczTN6l7oJjyroySU55Fbjdvo52xiYYlMjPG7dCTsBAMFI7dSL5zg98I+8
 cXY1J7kyNsY6/dcipqBM4RMaxXsOtCRHYWJyaWVsZSBNb25hY28gPGdtb25hY29AcmVkaGF0LmNvb
 T6InAQTFgoARAIbAwUJBaOagAULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgBYhBMrKEfgLgd0WcK
 eo9u9KbElYeE3yBQJoymCyAhkBAAoJEO9KbElYeE3yjX4BAJ/ETNnlHn8OjZPT77xGmal9kbT1bC1
 7DfrYVISWV2Y1AP9HdAMhWNAvtCtN2S1beYjNybuK6IzWYcFfeOV+OBWRDQ==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-04 at 11:28 +0100, Andrea Righi wrote:
> Hi Gabriele,
>=20
> In addition to the issues reported by sashiko, maybe we should also add:
>=20
> Fixes: 53bc5c556b82 ("sched: Set TIF_NEED_RESCHED before calling
> __trace_set_need_resched()")
>=20
> That commit moved the tracepoint after setting TIF_NEED_RESCHED, making
> this inversion possible. Before it, the callback completed before the
> flag became visible.
>=20

Hi Andrea,

right, good point. That commit isn't really /broken/ on its own but it's
probably the simplest way this can get to stable streams, I'll also Cc them=
.

Thanks,
Gabriele
