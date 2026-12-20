Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797772398;
	b=TVCwioDgSVMUu4VFiEEIyXFX+xPsE5SezbewS2V19j7xPOkhyzfYH1woO1XcdQ8g/+cP
	 fD23bQkOI2EYBsrWGKMaBjMrJ1KruVP6+1UkLG9lkWQHBuXOQVKejqEYLnNGj6MZXxZRi
	 qVrAKM/VUc8CWiZ5wGsHCQAf8n7q6prGAK+04aQv6aaVYYxsYzi8H2dL7uX4Zc+r95lh2
	 b1BAJEmdQqZIdSvkVYOy2HbWzBsIW/iQPyaxpEWMQXyvzzLBFmb1ARFHRcbc5qwJ2M+Rh
	 ca3yP3qlqE1xviN8yFLMq/Yk8V+Sz5+7tEWQPWsb4z4MGwbxdrzr7lNp+dOKfJsLJXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZU1CYaNI1wF+NDP9YysZI1hmkTrNOmLsG6NBQUSJ1rU=;
	b=1//jC52UOo4UVrD1q5ujnoEJVgFRKsJxuuhbOCKVDPcki7E2CHFaYO+dLLXMpm6Ur+9v
	 Q0AphhiL39n2SKhWcb6AtcuDu+zvfqZv6QbTWzU7bcOrERdgyPpHyZm42nAum+Q5U9TJb
	 PcubkfOlkacwiI8JBnMkw2Pl/BHOCH35M5YNuatSOcdHGhK8smO1JBAwkz65MJNw6yTlO
	 6hlUtyOGJ2ypc0qJrQLDZax++iLqd5PkVQTpAEZJkL6Yhe3irlOHsHCzw88dS2SNhTMPE
	 z27jPgHrQ9HCSEd/Z5xerMN9eBI6rNcfjXyUbSAALu7Ac5hvEHLXjdm/9bu6GWYim2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meshstor.io;
	spf=pass smtp.mailfrom=meshstor.io;
	dkim=pass header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=WJpqtUkE;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4DF2606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4DF2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meshstor.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meshstor.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=WJpqtUkE
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so28970925e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=meshstor.io; s=google; t=1797772396; x=1798377196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZU1CYaNI1wF+NDP9YysZI1hmkTrNOmLsG6NBQUSJ1rU=;
        b=WJpqtUkEEIdO6aeN6L6Xp7maWdGNVy5Ms2vj3FVGzz2ykwD+zPl/1NtbbyCOuBRF7v
         LSdeCgbTNVsWeT9u5626bJEc49e+pJsd264AKdPuqEy34QWz5ndBSES0r+pNZuE1qQBw
         mk19efHnZwtYGNrK5PDMsGvbhTmnPD/c0P9ihTqkedkdc9sOTWYgiQaphDNssJvt6qfI
         85JeSQu4sIiqu08l6tQkntDSK/5KEWnNCcYHHLTK08Lr9LmOD0yKngc4WoPzizHASTX1
         +eDZH3F5ZBt/ZAWvQmTc3F+CrJyMX6u3ZQmRAACzKa5P5UECxNJvdUN5jTtBfelbRDma
         GMtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797772396; x=1798377196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZU1CYaNI1wF+NDP9YysZI1hmkTrNOmLsG6NBQUSJ1rU=;
        b=q5Q6lNPExQcwonQ6vD2Md7JEzjifj3cA2g4QJyzNLgGzOyolmmhgq+RI79yBC96vzn
         U7wR4H2y0c40RXAoroRtGYaEPn58mo94g6oSo+LPnGPOhsf4WPeohK4Rn0OAHbDu5K11
         DzU7ilRxXgcwfYjhZe6ZfsbL84su5gq/6N3TdjRo5NS8eTft5lNxVp8FqpC1l5WjJuyH
         YLi2yjUruiSeQU89YIptFKjO2s7ub2tTQ8FPea6t3hrwI06jXx9FFOQbf1jDrppWhUeL
         VtbBdNynI3An0soa9ytq9g3e+pKCjPKu6hzaSCNh0o5oj1H5XxvHJyOfxPkJeX+/6XuC
         QiPw==
X-Forwarded-Encrypted: i=1; AL+hErF846O9WJZIS7D2JpKIsJ7Lbtgk4p2dDAWs6WE0E8Iax2woWsUl3JQuFkYf30P2cmH7mB+6hORlC//n6kI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG996CbxzVuoG5lcGT8R5NNxsrMVIGe6V8HKkc9JAkaXpgtTAcb
	B7psyYpUcC8CZtJ4MONsCYWz09cYSvIwTL8KIqnZILy+KrbrE21rZ5SFRhDivqVM6g==
X-Gm-Gg: AZFdTZclaisw7QbS+Yx3mv27XkuYS7O2PS3RC6M85OQDVHZY166W6YUN8GeYZHwMATS
	/kOOXFM9CVo5UUBzcu+u5rn73LRI8CY2IkiINgdYTYNV89GWTwYnmlY7i++wrnbqqNTHKDwhjtq
	Z4QNVj7Y1sD9ZKnCzM/c/5HIP0Pt0XZNxjVyGaEi3h1iuZnGTX1Lt4Y3QKsafeLViSgorvIAH+s
	BhYyZ8W4j5jM13ynnMfXfIME18tdbDDl8JBwraJkWMa+Musf38SRBx3FOrBa5TNLVRHuYWej6XB
	KDlcDprbER4lrB1cikkofTfIruObGzJJCFBAZXXtxpg96IZRtheiKrqAoCMJN4EZc+HK/HDscH/
	Q2Vf5ANH30uG8s2aal6a0Oj9b6e6bwtwNYa1itZye+6g6BwtYih7To3rvwjXx8tiZnttCAejCi4
	t4wqvKSFGuuy+XnTdGoMqVS4Dn/HbN4jipzEfYzs48bcQ0LDqrOrZEHY7HYGz9ulvpdnKv0wYvC
	W4miXl6j9oR/p2vyEJrH0uCz8eJihLKqpu1Am7kcvPn2sJwXwwHIS0f0uzI6PveXyccmYPQ02R5
	jS8BiJZPMWka0gT94ylVroaWlpf/N9L9/Rb0QhkT8+8NggFRL8tPgWOtKdSQ
X-Received: by 2002:a05:600c:4692:b0:4bc:549a:d53 with SMTP id 5b1f17b1804b1-4bdb2540394mr78523015e9.5.1797772396073;
        Sun, 20 Dec 2026 05:13:16 -0800 (PST)
Received: from ai-pc ([85.94.190.204])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm95598805e9.7.2026.12.20.05.13.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:13:15 -0800 (PST)
From: Mykola Marzhan <mykola@meshstor.io>
To: yu kuai <yukuai@fygo.io>
Cc: Song Liu <song@kernel.org>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Corey Hickey <bugfood-c@fatooh.org>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] md/md-bitmap: keep dirty bits when starting a degraded array
Date: Sun, 20 Dec 2026 14:13:08 +0100
Message-ID: <20261220131308.296969-1-mykola@meshstor.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <e2d949fc-6f3b-44cb-8012-8dc1aeec0ffb@fygo.io>
References: <e2d949fc-6f3b-44cb-8012-8dc1aeec0ffb@fygo.io>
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

Hi Kuai,

On Thu, 17 Dec 2026 12:50:37 +0800, yu kuai wrote:
> Sashiko findings looks correct, bits can remain NEEDED even after the
> array becomes healthy.

Yes, you are right. v1 kept all bits of a new bitmap, although no device
needs them. v2 drops them, as the current code does:
https://lore.kernel.org/linux-raid/20261220100000.612907-1-mykola@meshstor.io/

On raid10, some of the bits that v2 keeps for the missing devices can
still remain NEEDED on the healthy array: re-adding a device clears only
the bits of that device, and none while another device is missing. The
current code leaves bits in the same way after writes to a degraded
raid10.

Thanks,
Mykola
