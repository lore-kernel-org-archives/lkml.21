Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771423;
	b=JI0R7DWXjTbSlfqAyztO6q5Eye+3Mk60Wgg98+7povYq0li7YJ4d2INEkcg0Gqjxxovv
	 9vBp8TKO4Ik3nJj/wCTbt3f6nQj9r9XkipH6I+d8ztCAmCbh5KHvzwouac6IlNHm2RpoV
	 JQf0W7+VuGrQufb7XdOD9jwk3wutp1jrtrYpO5mpP47yb6ljthhKfz7cyQr5hYbYqWyou
	 499+GjWZbytvAQ4M7hMos++QsZBb0soJhoKWUj+yHuPthsKbROCA+S2sLWfHpICEj/xIn
	 kQ5oMsz7puJiw8woyTf1H00VOxhkJgbCN6jvnt4xTf0TNeeSBYRnYoMN27SX9VUGGgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=Cv1nHrVx+F2X8WGj3YeJ2eYnF4AtCXvOQyyrcNIBIjw=;
	b=shR3kV4YTe0aBuDgYJyM3LCiU1vCKRjKpGgWlVoKKXO0SyUz5n6VXJQ9pUsediDzN9hc
	 e6GF9SghprMrfQT5ppbzdme8sOdO9rpk4a2SoqSo+JuWqNcvCpayP+KyoXKW7HuyR72n4
	 ItqPWRlkWGCv+V8uz8Sk/zxtwyDgQjBWSvAPnbliM/5/k0Tj2OUwGY9zJLKYnY2GC8e3R
	 UNFIuHQTR+n2zbSkPYQ1rZlIG0PTAshJhiu8Mf+VYBP7Pcbh+Bc9JiWVaT2BXIbwTJNYt
	 mpD5cUbv5Eo2Y5oON5JiFi5ZbOXDWqajbWbpP3nDdKC9ZOfym62ZES9ukgDFI4WZARQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lXbYdRIl;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09EC7606A682
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09EC7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lXbYdRIl
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-99edbaa94b1so40459241.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796771420; x=1797376220; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Cv1nHrVx+F2X8WGj3YeJ2eYnF4AtCXvOQyyrcNIBIjw=;
        b=lXbYdRIlIJiPd+cBPNcNJsaYAVNgA6sm8mVHwwEZPgKtf3zU+nf1IBq8LudL6w3iox
         LtSgSxz633xd9/s4fM4Mv0dKKx9V7EK6/tLuB0GfDBY91uA3u5LkpaCskTzCOoiViGFN
         Rnn0IuoKtWhxYjyYBVNdGOeCUJaf7YMQChrPNcOpMEe8c3Z65AeoG/2W6Q/aVe/rimWE
         O1CWvx4dity9nSIEaOOwyyN9sFWF0+UinJw6ndsiSj1R9yleSVV0rqh+tyrtpGuOX+5j
         XfJjLOvYtkbASvx99GezTwA55vnw47/iHO108TAhPhlO//yHKB6bNjj3cWSYx/JfRg6m
         7MyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771420; x=1797376220;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cv1nHrVx+F2X8WGj3YeJ2eYnF4AtCXvOQyyrcNIBIjw=;
        b=unqd6t086NuoZ4ZTNF7rsZkGlJSDvINLrsu0iUtQOZQtw+WDk6wtaaD6QC3sA4G2NS
         qYIng25cxzvEQmAREskNcPdDGg2wg72uC7upP9RzAhVAYM0NXqfG/jJDWHarTeTBNrgr
         zU5P2gRhh6vnvwq3LFKdq28FVyhRQVEdljS9HyfRT4iKzZImzO2UZcpMHgVQHUwnA8Bd
         FLnB537yokiYdunjCL9ExpKf7JiUZIH/Mv+jiSPjrKC3DX5FcaFQX0zjcvavI+GMwJ7g
         iarZaKnkIkQodByhBFdslyW0TY2YVoM+GPlaZxXzQ3vP5qt60gvPG2l7LW9ypdhx9BqB
         p7VA==
X-Forwarded-Encrypted: i=1; AL+hErFnsWYwk1if+MozeSHBVyNLHkjChIdSHrB1rr/TeAkfqcMe86inxuXh8MFe3+0qj/0VsyP9GVCpclBapgg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFofsrkxJfR0jCIlucjByo39icojvJEpxE+6A04xHWC3vWnTYmf
	yZV9Gn9TOVflgF5lQs5yFbGq77vAA43WxA+FT9p0/P+fLAsti4CBcIfD
X-Gm-Gg: AZFdTZfd736O9OcGy2sODxXXHSHxIW0pn1Vca0BWGVpayp1tqEsC1/fpjIFgJ67jZpD
	erRUrNe8MTU6JctnHyHDTTOzr1XNpe3Z9apm9Oew9k/VGd17Y2zzgxznZNUe+lUzyAfuHdK2PQc
	+ERhMzB/Tfnz//kyMSbgN0kBA/MoA0XTzPEzZVNwS9YoYLLn8q1rJsB7baRZEF+SfH3SqfKZXU6
	2vPirU9WuqakGAsZRgycNTEoQ6IiYreu2l6X6BDQeb6E49mlYkq6oYA7W44OeL5SGiav9zloTHS
	cLmp2c31zTcwRnqDMMCK0fvWRQH7keGE6k+eBTYXeEFg7kOwcwfw0Jc1HGdM5TknfCgejbhnyJ8
	6LLHp+0jO/yDlfhPNatEY4rL1CVKe9HD8IUGUcsWsTaC7oOpuHZeH3EeViLc66jE8xXoCo2o5gM
	3OpjC8EDj3Dxw5GMDIQhG0I0ofSW0Rv5G7puGDTsFibN8cNYOV5/Xl5xcaskMn+EtiLB+rygMh7
	oeDYP2bmXoFtXqpJIGG50zIrTaNBBtLiKGUVAzub7d1VGOcFcPwlqeAmh87bGLF8o+XgBBGGYgu
	fG+tGYThezT5bGhzRzYjkBX/YF5jBHfrJmV9sfY9BZkcvobH2b21I/9YZGqnuJr9c3dixHwP/RO
	m1P18B3pNOCbUwbxJunk9K0VWkJLmBksAXQ==
X-Received: by 2002:a05:6102:390d:b0:7cc:32ce:4c51 with SMTP id ada2fe7eead31-7db48f40295mr427766137.8.1796771419619;
        Tue, 08 Dec 2026 15:10:19 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db484c6e67sm331503137.6.2026.12.08.15.10.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:10:19 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 15:09:52 -0800
Message-Id: <DNFQAUOXNSK2.2IV1C3OHBZ1JO@gmail.com>
Cc: <kernel-team@meta.com>, <linux-mm@kvack.org>,
 <linux-kernel@vger.kernel.org>, "Sashiko" <sashiko-bot@kernel.org>
Subject: Re: [PATCH] mm/slab: do not check the cpuset if !allow_spin in
 get_from_any_partial()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Harry Yoo (Meta)" <harry@kernel.org>, "Vlastimil Babka"
 <vbabka@kernel.org>, "Hao Li" <hao.li@linux.dev>, "Christoph Lameter"
 <cl@gentwo.org>, "David Rientjes" <rientjes@google.com>, "Roman Gushchin"
 <roman.gushchin@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>
In-Reply-To: <20261208-cpuset-nolock-fix-v1-1-673f4c4d1e2f@kernel.org>
References: <20261208-cpuset-nolock-fix-v1-1-673f4c4d1e2f@kernel.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 08, 2026 at 02:36 PM Harry Yoo (Meta) <harry@kernel.org> wrote:
> +			/* Avoid acquiring callback_lock in kmalloc_nolock() */
> +			if (allow_spin && !cpuset_zone_allowed(zone, gfp_flags))
> +				continue;

Acked-by: Alexei Starovoitov <ast@kernel.org>
