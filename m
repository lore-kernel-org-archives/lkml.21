Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796521607;
	b=Qcj+l3n8lqgEb6otZ7G81sHz/01PRQubApPFLlkfKnzc4jbB/rDBUKSDpEVqImREV+EW
	 b+vqC8CUkTvN6oLHKpBk2FT5D5E5Ip1Nj4NFN5xBYZKOFuglINouahTJnr0vk5xZ01dfm
	 VtAzfLsVJ6H88fUkUO6QNs2wMsyTcKB0L2AP9NL2Q39WUEu+rOntBg+Iw1pdNXR/vx4K1
	 PHu3SQiOgZnJ6GQP13rAk5sm9L+hSzJmqoAak/nGUFglqezHtLjw5Q4a7b16iO2lW5sQq
	 pDVWeOpNhBJy1gtgh/WtJ4PHypIXKLx2sAu/jIIhueFJVs3Xv2f+/jw7Kdu8fqLh0yA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796521607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HRaxYD9kmqTYLKNY099HYDgnGFOcMYL6/cCK6sx7tgo=;
	b=aMag9N2af1o7OfPlqjf/PZqISZZzjt3ifNC1JjHKyw4XadnOkJlm4wVlVgfgJY2ae8ZG
	 zcnmIUN7NIYqMpHY7BndJ/9kpj8IKsugzyFF+29bg83fn0r7UKhTdORQUFEziTW7Fii6P
	 AQlSnDlX5HzgsQRuhH+IsZQmxkTir06hcdQtJ0zZPXH+ib4Hymm/hqqRHe6COBy8XjmFo
	 xhfa+nyAtteKumVH8TnjQzeLn7n34mW2F0xj1WkSNg2k2Z50gUPj0P2dmJuLaLEyZS7A9
	 zx/cVp0OlXFYX9EpvsaSkJ9RaZ9sIl3V2uaOfE5Ye6TVk/nMRWfh5psW6S0Z69P+oQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=bwPmaA2w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43853606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 01:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43853606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=bwPmaA2w
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-15ea896ddc8so2926595c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 17:46:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796521605; cv=none;
        d=google.com; s=arc-20260327;
        b=Nrd0OXQ7dCBGda4UAdJU2NUG4opuCMUPHGs2JotMZZclS91fSzDHwqcVbDo6DF9z3m
         7jZ8eeFVb8LbNDh0wJjUbvNWfZEoMKkC11T78LiwahNu0BWHK9cGViG3dasKkPw8BRo1
         GAhGGaBJKA9MHC1+luT181OuQBzLEoAgbpx3IniQQY17fqeFKjo3RKXv6UJHjkfdl30W
         mMzpBKzwgtS0kOkpDs/6MBymO503p3dMhlmY8OowlsuO/tz1RjG90aHGTp8aUMh/o+8A
         7R56C32gcWXDRe+JWWnM+TuT1gTVD1AejlkXBDO2b0L9OeJRenZAmCk2MbzjW9Hm1coI
         P9fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HRaxYD9kmqTYLKNY099HYDgnGFOcMYL6/cCK6sx7tgo=;
        fh=7ddHgG5vtltBhNoFuz2AEWlZvIuQnv1hmfmtuoc31kY=;
        b=FKJFI+P9RfNi2rf0oZrfuC8SIg8By/WoNHkMojDn9kVLfA1Onz0GUz48ccvcguRQ+r
         Y+eX9zvop6FHjlF0FdfxN9AMdumELjgSKJPuqxc6Y8UYEJIWyPd+SZo6wYQ5bck1FIwU
         tvS2ngd9lXrb+ActtOrTjvePAYuAS4GeVqWprkYvfFNOAEvEftrr8QoFstAV6WKPodRW
         hEaFRrNCXof7Ss/+iYfKC5NdQchnt6QKSScjoym8ipZ6u2KFH6m76o1aOlFFGsQ/EI8G
         OLquI1RLYupQDoQBiDgG/+iCKNQs/g2SKIPJ+sWcnIN1NUebyT3NqWyYkbsz9S/TafJn
         HbfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796521605; x=1797126405; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HRaxYD9kmqTYLKNY099HYDgnGFOcMYL6/cCK6sx7tgo=;
        b=bwPmaA2wbkYQPiDWHXprAPa0IbXa/8pHKHA16pzM8UY5wwpGDgQm6SD7oCVf7GF8dk
         NDsiyT/mL3aKRwPwX4wlzC009ca8I1Yih3cdz1PTgKrgIWtOKQQBac0iTQY4w2bEg7Ai
         I8A+MznJzyIpKtxTqTtAsPackL/SBrMZeZ/cQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796521605; x=1797126405;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HRaxYD9kmqTYLKNY099HYDgnGFOcMYL6/cCK6sx7tgo=;
        b=KYhmGksr4WunSRGiaBjwra3TTpcb866vMMVuVPEnkYM6rYLoQ8lYtPFS3osmiqdXuz
         7Ri3fU1b8vU1rLqvh61ZorpxEXU1T+FNBhkbKW5u0KiN8iYVpMIRruizokK0vSXheOcM
         9FNPqItqbuNrNiz8S8T9QphQzsnyQYRxiNkUXpXdd+bd131O3E3c+AQ1FNMWpOH+XsKE
         8fjIO4/DeX32uJgRQH35Vgc6LxAYiVZp7vV7VTkr1kgHGNOtyk9Y80YEsMoPFlAtjCXl
         tIEcNm1SP9hYWJLxpbBaJNyW4ZkvRPqIHAYaGtmxFMxMsnU8ykjjEb6CXWng/6j7KUPY
         Aybg==
X-Forwarded-Encrypted: i=1; AL+hErHl2U9G6YFyrP6s+SNiSBhwMsageDJEAqYgWRb3c71I+9M9UUZ20k4aKT9eJcL1mo3x+/fWtJ5K54Loe6E=@vger.kernel.org
X-Gm-Message-State: APuU4Z8D4LnEa/xIQYUxfjCJ3gKKlWvQxiahjH94fUyUM9JO256VFUV6
	Q7a8azpor1mOzMYbl24USFsCKNb5IQRivnlCwbOjRrr6MUuYwY+SLNajaTlTImMKBFLZ1B4ABwP
	pyTaqUFukiy+ZHBVdeM0WpG6r716P02UJpt2rrwkE5w==
X-Gm-Gg: AZFdTZed8/dp/KzOO3U1hI1dpZaA9FRPqHNE7snwAYIgW4/+s4pUjXxoVXM4bY9R7xA
	sIMK4q5NUDhCvoEB4Vo+4Z4dZ94X+R0ixD2JPI9TbWpncVa/x3Z3md8JyoiXYMceb/nFkBREez4
	12Jt5RUUpy5gYHo6MVL7TwNZGGyd3rl7Bo+8Z2veTjHAuBvMJO/427MBOctqP1sISjlI0Oh8aw3
	bVo+FjQpTf6P0lltYtD8n8r4UuB3ab6Wt4uA5uE1a6ro7ri3/v3keaBv2Z7RMCve/QKZQazu5P6
	ctfw/+NLLlDHlxxnUCouC45ldfMB/4+gVXDd1BA1K/4a4QfmlXA4E/c5xhn4inr9W1Pntmt0DZD
	MQTYO5g+ZriZxSjxGkjeaFE8SglKu2fuYwy41S+j34FHn1EMwlAEJtoT5nB4=
X-Received: by 2002:a05:7022:281:20b0:1a7:e1c6:6f33 with SMTP id
 a92af1059eb24-1b5e66455b0mr874779c88.30.1796521605237; Sat, 05 Dec 2026
 17:46:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <88e752e0bca92c7b65533cc1b334052dd272f8ef.1790842086.git.fthain@linux-m68k.org>
In-Reply-To: <88e752e0bca92c7b65533cc1b334052dd272f8ef.1790842086.git.fthain@linux-m68k.org>
From: Daniel Palmer <daniel@0x0f.com>
Date: Sun, 6 Dec 2026 10:46:34 +0900
X-Gm-Features: Aa3M54pl2Rqr7jybsV-8gYRcLL7650jm8kazr4scnO92pzzjZKljpt_EqkEyBkw
Message-ID: <CAFr9PXk=FT-=pReEe+xiY_hfYD9B9V4L12O99cJN1j8uSEgVsA@mail.gmail.com>
Subject: Re: [PATCH RESEND] m68k: Handle put_user faults more carefully
To: Finn Thain <fthain@linux-m68k.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Finn,

On Thu, 1 Oct 2026 at 18:10, Finn Thain <fthain@linux-m68k.org> wrote:
>
> Running 'stress-ng --sysbadaddr -1' on my MC68040 system immediately
> produces an oops:
>

Tested-by: Daniel Palmer <daniel@thingy.jp> # MVME147 (030), LC475
(040), Eltec E17 (2 x 040), Amiga 4000 (060)
