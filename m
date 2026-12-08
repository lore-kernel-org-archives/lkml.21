Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735606;
	b=oD5he7rVB6j8Z6H4Vvf4TRh1PUJL9wPNBXeTnupRjgFy7xm+QntEFRg7tszeZBQ4Wmua
	 iczUhRb7/kwS3HDFWhb7gFbD3Qlzup2ZjXjN3xDeOtcHQi+BaKnXakx5LgXtwYzwgBCgX
	 klVT3DWnJ4wNjr1qJDU89KggNwOZCD7uLih0OddPKhxmPzAh5iel6jaj1G+lb4FoKOMN+
	 zGYW51gnHsZhMofXf9iyCG45MYc9Qldk8NGwNFvRe5pNO3rJfR1zhR7f1SeSZYwR8KxIP
	 ETI23K5hyYgon1LG7itV5jczQi9uOFdrckMr9qjZAjc9goHOBCGD04npSfJeERLWtgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TVtpyI80l+d3WKT5xe/xzFSPw/xBedMQc8B5t+mjmxM=;
	b=LnvCNjLi2Y3GwuaY9ERiHX64D6RODEadLlV3s5R/i7CguIs7vNRJRRwy8BUDviOyJpH/
	 nqXO3IlrSyzJVVpH92TLUO7zQlEpcKViJBdjQe6RWwVblYE3koqb/C7WoHRQvo9SCNnwh
	 jiudu++Q3+BFU4Cb00Mg9z9kHPbGwgCaLsseojO508daGHJtJLLxc36xynD4oiKzMT+80
	 0P6R1A08qlqEByuZvWY02aTOfmGm4eBjqQPPpen2TI8wRnbG0OD5whsubpgKJXtR2MR0g
	 kuFE5IMBQCuauTIJXz0t7tGPyVCxaBQNxkQunGxqgRzrN4VH02g/PapMcRailkUFSfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FkU6+uGF;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75538606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75538606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FkU6+uGF
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso482022b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735606; x=1797340406; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TVtpyI80l+d3WKT5xe/xzFSPw/xBedMQc8B5t+mjmxM=;
        b=FkU6+uGFB87O+3kqGoFUsnj/2a+O1/GMODK6NPU8Rrkx2Q2wPcRlkiFlZ1Tgf9IPXq
         LVWah/1/96C0MpI0HqHXep8y0q8GLjAreVwmoyYI5YpsN8uUwyM/6Mtm5KOoNP89wdWJ
         PLEKfnBx3wVFf6jMe3lv98EV9HxNv23rnIHa9i4GyIJgs7P+WbrZdDarfLY18AFNThVV
         ZdeTK8z/kcWYaJspMZr5Ry0bbIcRORnpkAGwUBFSER+1/GZn5QIYkKdJkzLZ5rTk78iY
         2h8qc3p6/+3xJtL7UWbs2jrNl9+uh/wRV86+rAnFCa0LvoKMketO8uDiDpy53SHW6RNf
         5EbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735606; x=1797340406;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TVtpyI80l+d3WKT5xe/xzFSPw/xBedMQc8B5t+mjmxM=;
        b=WeKIH45DTxzBOXPocqk2QKBW1ngBWT6mb5cFRuSfvDYyYoP/edp0aI0+9/WEIQATOI
         TwrEhJjXBBGw72ButadPYqgKH04ya3aJhL8yV133wO1wUlxE8t6oQkVMiZDzgTYMAj0l
         I/Pj24sf2SUiD/kkrBMgqr8qqGzjtLlWpDP27p52gTr11I9cZ4d91+9nZjwtocxtUKHh
         gIs6K7BPgE4dOAWMi+fbYNFF9ceRk+5U9r5u/ALjk5pL4eHgwV7OdAGD6WA9aKwS6Mdx
         22u6bFFYrRJ3ulhqbo/vz+Nst0lIm5xYjvW0+ZMnE8eKlMyJaOb3zajALXqcIX85t4i5
         K7tg==
X-Gm-Message-State: APuU4Z/tzdYva7do3nSBeCk9rqRIfxV5yZsnRNnBrjBAFKddCtjkSObu
	/f19VK4/fHRl0KUqqY0Ou5T50jDOYIJsHIomKgTA0hrPJco0oo9iN7GQ
X-Gm-Gg: AZFdTZcuuJBoAlr38hzxmC6f87YzSRfM+CLVBJbAtUMO+zQ5jEKyAGDlMBSA15O7Zc3
	keu58zcqUrS5KyQetRka5hsFAF0PZeaK6EUuUIxjcLKeqsAh3eiGLztyFdhbh0EFhESrdLadxjt
	RkTb1aYs9jWewNgHb5mNcGPiiioeqwqaHS3hSnc552DWVD+a+WXtwPBr7Yuv/kAb0WnbH+a73Uj
	9sONIBXmxasM3DZfkSKxkTC97RQ1x3pT130kxwXd9S4l3yZU6SV7KP3YTFexIpIKglRrNyzJ04T
	8IAK/pvJ0diEW8L0CsiPmdJQ4PLou7e/GZzugDswQw512jUX5u8UNzPQoLapLYFAcx6KY0PxtGx
	TuAn7mxYMHq6X3+YPZDvLHKCpvfYM/DHihwZ2NRso9NN/IRzrOimm8hNFdI9Snio1n96b0Qltxk
	iN8lIFOyT4ZESLJuFJojYfeTEPuPxSmU8IVLoOsCNrSoboIpEnwgB8+XUOtWmhAGV/FyksWp8VF
	mxgvLbG8Osv1QtS/jsibNhXqomwtD3Rcs4gggRvjy2PXYtLZEBTpu+FCLsuxcHOVxz7nrWt8HAO
	ipHPM9lcdss7J2urJMuQvFuV9CB81hwr3IqD+SJZ5fnJxhIf9eXq
X-Received: by 2002:a05:6a00:1acb:b0:8a0:5eff:ad5b with SMTP id d2e1a72fcca58-8e39fa23377mr1836417b3a.33.1796735605745;
        Tue, 08 Dec 2026 05:13:25 -0800 (PST)
Received: from localhost.localdomain ([103.178.205.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8dfb3cc7b48sm5629946b3a.46.2026.12.08.05.13.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:13:25 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: sreekuttan2156239@gmail.com,
	tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz
Subject: Re: [PATCH] ALSA: hda: Validate codec address in get_response
Date: Tue,  8 Dec 2026 13:13:00 +0000
Message-ID: <20261208131300.3777-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205093729.3271-1-sreekuttan2156239@gmail.com>
References: <20261205093729.3271-1-sreekuttan2156239@gmail.com>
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

Hi Takashi,

My other patches were reviewed, but this patch has not been reviewed yet. 
Could you please check if you received it?

Here is the lore.kernel.org link for reference: 
https://lore.kernel.org/all/20261205093729.3271-1-sreekuttan2156239@gmail.com/

Thanks!

Sreeraj
