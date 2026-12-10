Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945751;
	b=q9yyey16cdOEiSXw1kZg2+ti57C8ojBcy7nSK6ZN/jz0Vc5sHwGvtfo3uKP0xRNYV4lU
	 Sie0eWbNsvtHjkUJ9ZSB3cihVy1vMNfHkigqbPyzBpIyJOkh1NNUAXztCWHN+pEd4ERGK
	 UBkjnkoOFuMwzMOWDDgyrjfumdLcqcpuzX7/B1Wp7qJnUKxAXwzOGbSo7Fgq592GmEwXo
	 w8IHjx5njZiY8bXW0Y4wN1EpYe2oj6vriYlevI5jr4pbTYaO5m50w1QqfQK+VIe+DUf9Z
	 2jKdoOFGFClqxKkF7zB+Tmoi1FgJEZrFTeUY5UxsQCc34obYDYVg6O+/S7wseL4NJ3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JcQRcBBiHs03aHTCPh/moqfZfHvN6PCMAj3t1Cbig8s=;
	b=ImstetCpu0Ik5wU5yqGIAGv6LKNMCvaQGP9OfurqEyKnsDuNNu7/QE5XYAIQt18bpEAd
	 V4OLKPvht5nByVPerEQP0NO7ioNzLSNo4xkMP4OmZuWgDYy1WsSf4WT1HN3PazWXRd3Az
	 pgPfdVc329iMwGCFvllfgo6yVcvTavihrFMrddBSJIF/D7RMhxBnlG9Xp1RfmdaYzoxxy
	 2FDGJZxho7vIaU0x9hx120DPJw8hMvx2shIWJO2kbvlZBAzywqTKG/xavxaQOz/WM3tP9
	 f4zBzAI8XzUtxYC8hp2qwXUXKpxgHM/7HUNjLyMa+h7i864x+VSTwtwe1kiFeIbUekA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHQfG2TW;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C360606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C360606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHQfG2TW
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389b4de3b08so28710eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796945749; x=1797550549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JcQRcBBiHs03aHTCPh/moqfZfHvN6PCMAj3t1Cbig8s=;
        b=GHQfG2TWl+j530fzDer36JwPKXfdd7EOjrwdNFJiMcc+w5tsqPLzy0dXS3cw70pUfR
         58NWiUdZRlmYwqvXOBHJ9C3oONYRlj4gyeNzbf/tmEOb1r0p2EfGCJYm12KrH+XkX8AG
         ypKtYarnc78xKmkwNp3fQI1AkoAjLngiVWERvZeJa4TKieD0RGjcfFLnF8gUdjMhjiUS
         UdmEkiw4cxE6auA7BEasR7nvvippduX8DpWx9lVX4tq7Aj3sIrGMfO+H3vYD+mPEyyWj
         k7vnLCNM2VuQggfqKsshUyy/L9Q4AUS7+B9eS2ObhhXvVlAioOaCHqe12rFmDjpdwAey
         HiCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796945749; x=1797550549;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JcQRcBBiHs03aHTCPh/moqfZfHvN6PCMAj3t1Cbig8s=;
        b=dpAwcZwkW3UI5surKbhGTzOjiF0BEvmz6yi40MRkGzUuB/rmgoVh3hQnjduCTqdWhj
         ELzz76pZSxnjOV66CPOQK4ReDHgij/YYLKQbjEhFh7oY8qvi0boF3/6p8Q7qJqrH9vvT
         2SqiWDZnAOdz6/ZEd0QfSUMplMUEtA7Abt2UuZBnnurIhF5jd5sM/dkzX2ODEvdpOD1j
         4VSG7Gq7szJsZ/vgW7op2Ytcqe/KtoeZxrKE58+KIsXmYm88b7WUwNyduy7zfG6DLZ+B
         GqRTXpQ9ayQM2xuEZMkQElfeOPhpBRJM4oX/LiktK58Wqb6vK7mg0X9MAHwpE7RZhrcb
         9ONA==
X-Forwarded-Encrypted: i=1; AL+hErE59GGOT8Blyn/yEwDE7uUY10CBvfIaSuXFudRmf2hWzKevlJyoc+gy7zle+PBsVB7cSyhFOgAPkOR5htU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGzl1lAz9NvK+Q/fLW+MXD3alR3rSCu3tqy93+9KdEpHxxMW8V
	dcGfbjfBcX3jvaPuZvb/QqlCfn/V4AHSk/DckcvzBAaABwu46stXsst7
X-Gm-Gg: AZFdTZfXnq0jmbVhyPL/PKSsEslZNPq0Ns8qpKXCvAXf5wajy1XCjsJTNKKumy3ohVA
	S38ZYWa4yfYioBRmfhVKq0K7e41FrL+byMBmvcxVMb4xPN+doYeIvJf2uEVzdFjNrtSwiCbLOAa
	L+2YofoB/XZpvEF6dvP7HjZksf2Pf3OMYvomDMGQh6G2048pUI3/koQ9OpTvfesE2rOMBcV6Y0j
	CRy79d2xnr1vWTfENzs79gCizZul95CXEuJQIbXagTfG1GpNSVKoyoQ1HYyGEKVvxGF+L3b6yF8
	kegHICZgxZyTvcrwEWxWne2DWaD6BT0xJ8LsIqd5FEIbyO16YaoHrz3VdHCmQi9qsdrz2DjO39g
	PdP0NRYqUVf29Y/Q6L2y1b8PXM6dw2kQyPb+tM1g5CRE+EGbpLVyD4QYXZlS5yRbM3a9fouxOXF
	WPJ/qd1IxtJNHM0HDR71qbaSOt88MIeG4dp6Drfk3OAE1UMWWXefHy0UOyM/r/nQ2WCSjg9Yxni
	q19qau2vZIF8BLbGuEAE0yaV5Du5pib+psq7XelESxju6DkKxVNa8HVxU0o0eTKEi5PfJtg0EZ7
	hC4Q7GaojgCuL+9jR6pBq7RqRvfE6kMmf+eplTmVHvn2LuJ5UNPWKyWLbaVQKfGS0/IaxxWPz1I
	+aTTiAnjCRoj/Af5XKlgUjBW+3yb41k1BM+su1SjS
X-Received: by 2002:a05:7300:80c5:b0:368:7c2d:a612 with SMTP id 5a478bee46e88-389e35f4883mr669960eec.10.1796945748933;
        Thu, 10 Dec 2026 15:35:48 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e471c692sm955180eec.28.2026.12.10.15.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:35:48 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Jann Horn <jannh@google.com>,
	Alexey Dobriyan <adobriyan@gmail.com>,
	Oleg Nesterov <oleg@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Paul Moore <paul@paul-moore.com>,
	Chen Linxuan <me@black-desk.cn>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>
Subject: [PATCH 0/2] proc: restrict access to /proc/<pid>/timers
Date: Thu, 10 Dec 2026 23:35:36 +0000
Message-ID: <20261210233538.29552-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

/proc/<pid>/timers prints the sigev_value of each timer as a raw
pointer, and everybody can read it.

Patch 1 makes the file readable by the owner of the task only.

Patch 2 makes a file that was opened before a set-user-ID execve() stop
working, the same way commit 77b9b342af64 ("proc: stop the ksm files at
a privileged execve()") does it for the ksm files.

Hungyu Lin (2):
  proc: restrict access to /proc/<pid>/timers
  proc: stop the timers file at a privileged execve()

 fs/proc/base.c | 31 ++++++++++++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)


base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
-- 
2.43.0

