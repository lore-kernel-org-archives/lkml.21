Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962187;
	b=pGwcW5Tt3y1+WsMfBsjeVYOrkqcs1fCTBM2c1z4RE4kQ/v1YcU2rucE1ah8LdzOp1o1t
	 4j25VIzpdRBuad0Uwq3E4J6X/Y2qizlokLWmS2P/Eq9xcd07p9CmLBD0rDq+tewb19Z5q
	 BE3SPrgEFfHD9zvNza01gyZ5rCqKgVTwU2BZNe/sy8jp1VMzd24RPaxJ4CvVbZsncu015
	 SNR6zYHTeoYnk7l/HfH7l0Hl9KPt+vXAZGmm1Nd3CALu0+gTpzMewmua9T73P58lnkmLa
	 sILvlpe7zSYuX63kJe5vi3AWSWeWOALFD2A7BsPYou6At3W+QkpI+9g6Bhf32AQNEDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G+15RcpF5fuJcQC66HAg9YYkftvxjRaQOo5958Rgecc=;
	b=lnh2RXS5d3bwD3/6E1ifn3Q7BPQXjDHDExym3QOcUawo2r5OgKy/99gIjZLZXJGu1XlK
	 jA5+KEzrpTdb4RERR4NqZrhkJaG0Ng732/k4Ok//T+PUXRUkzPzxhB5DftdqG8/rM5K1i
	 stV+K4XNti2xvTOEgcQ3F78mQvi1mjmeXyMZWgVi9vr9zIKhjRH+kqOMDAMojfrD3Mgya
	 wnVW/RjtjXAmhxF9z8864hEoW3HXeY2RHz5nCxct/rPKI4ajytGuP/DghGUSOM6pTJe5B
	 AhDWdhM98tOtfSekfo2BIh7si0ybsU8vxDZDis/RSGY7+ada5J2quDZLvg5IGTwJlXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9UlVGas;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDCA6606A330
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDCA6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9UlVGas
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f08b80a840so2367915ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796962186; x=1797566986; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+15RcpF5fuJcQC66HAg9YYkftvxjRaQOo5958Rgecc=;
        b=o9UlVGas9CIxNUy4TzY1NZ+QQie4JFk3kzGg07FPoNJPuBPJ1XW5/i9dzKRPmB0mC8
         1QTsLyJmMbc51uu12jSadZl5oqJ2EAHfOcEj0KIWSNNXA4UYhgpZQ/e9USSEdnCYTXgN
         XuawxjdmfaKyn3Lsk4XjPH4ZK4YIVRCjQdWN5mgXTwTYr2GUgJS00+GiMtP5bXo128xt
         +PpQnmVplCKLkmEETh6ERF6MQy1NFCUvLdrmq5gUP0agrxyOuD3TiSECJ42IbeIg1oxf
         pQM1BVI3c3pGLP76qWJ/BK8fi70ewjFXRZwdR1t0r/AcGj0NKSi7ANReyb1xB9xOJ4rZ
         ABWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796962186; x=1797566986;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G+15RcpF5fuJcQC66HAg9YYkftvxjRaQOo5958Rgecc=;
        b=mTqOB7MtVv3HPpD3cKZP+4xI+npZ0yyiOgt+x8MyTkZw9O4Tidq3CgaCMLHgys9K5K
         L3EttmcJPiNVaN0J77Hc+fgsHzsuzXXSaJEK+4KBf4VjtvhQIzSe+k2liqjMJVrZe4H1
         idsG35DObiqmA1/NsgSQnu6soJORxO8QsjpNAbuX40olpu/s7pJBhE1kn+pVOE8u4jGU
         Nlr5NXHc/gausl9w6KbwP++weKng/5E4zEm0s2R6hk4XMlMM4Fb57m4z5AwojoYHKz9+
         QhZdv80Q1GL93HGfLpAD/M9/7XAcwuKw4GYU2hD6hAlZZZe8lQMAl9TXNdK6ouVx3c9m
         7zYw==
X-Forwarded-Encrypted: i=1; AL+hErG2u4ruYJ9WwVyTlnPy3+Hgq4dgvBolwOkhANZZ0mYIQarzDHPPixEtxGa3RiqmdUIA8R/8t/9NLoW9SK0=@vger.kernel.org
X-Gm-Message-State: APuU4Z86HkmCP39NFy5Rg2eUW0rMiDB7aYCahCX8ihKE0oB30WfpTGxD
	NgEaVVQFnUdHGF0Jmpdu2ZlYfI8pHcdDzllXfvuAeRHsjaXU1BHtSPxZ
X-Gm-Gg: AZFdTZcQKHHxGzMuzu+BqR2RLyRCjqtgu4hRVDhhEJiZiZSDQWIh/6X2HqCv68J+Jp/
	vw3yld0zrTXggMjPfDvnMrUo8aKvcdtyaCJELKnmSC3/uQsZabvZImWsQZRL/rFzbXqlSZGDuHA
	f8m8xeLwPYwassSgRply6/naeIZsyGdEWqiMa5HbfA/1VybfLEj55Ae9nbw8V4qVmZZyDvEAVET
	mmoYlNVvLBIp5L35vmnPCrNF3Ed5ClnO+9p9pVVbDacV9WL42C4E2vc1H3TSKCQH/BmEuSy2J6m
	/HTABcRsrxhmZ+yNj8XwtrqOso6DDF+7KsgOSkBXlE/bvtz0d83c7Wx7FzjbV9qRbczHTSmc0Hh
	HuAGwqJL5di+gNPPU0m9r6H+jQH9uK3W5qyUclK9Son4rNiZ4oE00ck5gm1Ka6sqTbkFIGgJS6B
	8OrCwV7GLhpoC6rcqCLds8rRtYbFis79mQm2+2UPOs70JpE6jO0zpT6u2SThirmHeg1Sc82i7qq
	sRtPF59AOTXz5XUIWkRrGo7gtDnTnaY00lE8D7FTyG9uW6XMEH3hxuBbeADwUNNyxWgXcsD3NZP
	TFWl4ScN8eTDAVUDzPuaIDII55EYw7Q11e8S49qn8HEz17NY+H+1ZKjVuuDAM1hafmnLqYKqKtk
	cg6MWjVyJUWwaitxXz5UM67VUvZ4+AK/BKvzgYvllmdQc6CkASUZtUZjFkGfVi8MnaaI9Arc1i7
	s=
X-Received: by 2002:a05:6a21:3285:b0:3e2:278c:297a with SMTP id adf61e73a8af0-41f2ea8202fmr1500874637.6.1796962186218;
        Thu, 10 Dec 2026 20:09:46 -0800 (PST)
Received: from localhost.localdomain ([2001:d08:c2:ead1:bb8d:b848:d7b6:f391])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca7ea6sm545534a12.25.2026.12.10.20.09.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:09:45 -0800 (PST)
From: Isaac Furqan <isaacfurqan27@gmail.com>
To: Diogo Sousa <diogogsousa@gmail.com>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Mario Limonciello <superm1@kernel.org>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	David Glushkov <david.glushkov@sntiq.com>,
	linux-pci@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI: Disable async suspend for AMD rev 0x62 ACP and HD Audio
Date: Fri, 11 Dec 2026 12:09:35 +0800
Message-ID: <20261211040935.8840-1-isaacfurqan27@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261016135042.44914-1-diogogsousa@gmail.com>
References: <20261016135042.44914-1-diogogsousa@gmail.com>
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

On Fri, 16 Oct 2026 14:50:35 +0100, Diogo Sousa wrote:
> Disable async suspend for both functions, so that the PM core never
> suspends or resumes them at the same time.

Same failure on an HP OMEN 16-ap0xxx (Ryzen 9 8945HX, board 8E35,
ACP 1022:15e2 rev 62 at 07:00.5, HDA 1022:15e3 at 07:00.6, Realtek
ALC245 codec, s2idle only), CachyOS 7.3.8, pm_async=1:

  BIOS F.06, without the patch:  16/16 resumes broke HD Audio
                                 (CORB reset timeout#2, CORBRP = 65535)
  BIOS F.06, with the patch:     0/7 resumes broke it (5 manual, 2 idle
                                 auto-suspends, one of them overnight);
                                 the quirk message is printed for both
                                 functions
  BIOS F.13, without the patch:  3/3 resumes broke it
  BIOS F.13, with the patch:     0/3 resumes broke it

On Mario's BIOS question: F.13 (2026-05-22) is the latest BIOS HP offers
for this model and it doesn't fix it either, so that's a third vendor
on its latest firmware. The patch fixes it on both BIOS versions.

Tested-by: Isaac Furqan <isaacfurqan27@gmail.com>
