Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796176881;
	b=bmKneMp1+dseHBXP7cvfMbaYVQmlGB1c/VeNdvW6G/9/F3lnd49xz88Fn00dU8CGBNnY
	 Nmikp78mdnBZ2C6Zwo/+DHYh8urfDxPLnHpxk0KLzDFIYRGZ5/1YXzdNOHWcdYHm/D/7T
	 Khb9lMrpjfGTnqxDL0KCt1iqUP/lAMCbYFPlE8SJJyDRX0c/THKkQCz9f1BSKmssg7CV/
	 kE7Cb/kWMxVI8Is9/PEroIsWH221NJPLyIXZzEesNazrDM1+cNumHD0M3xY2gY+kVWs9c
	 vpGQ6OTpFHQxEWAEGilr9W4w0t5DQz7TUBxShDq4kgOuuebHCJn8qgHs/2U7oVFM+Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lI1GhWYZ3KLCR72HlkewPdpg437DUNDqxKeXZpYnGaA=;
	b=KvUQaupYZ3cXdE77g+/fhykQP787+ZLldQ3JbVuT1dY1FwG6ubi7Jfykw5pqJgP+PKg6
	 KAtMwF2/aIuaiqkfvLCbH01PELWx/yJXcfXeZZymdEtjywShWT67s5pFzemc+wdJDO5m7
	 IvBf8hmVAarttbFLKGrTxDTnImLG9DsUTSRS0dlJ6AXnr9bSUZa0uqWqhQNHdTG+SpRZk
	 CD2wEddyzJPaqBYeBmGZjNiQHsspzrVtMgaQtDkr+pf6hexUJkHd728gpTqCIt0hAZR9e
	 K5yE/4KlPQ9Zsekt3Z9s+FRpZpPI2HtUfTXi1H5Txs23n+vbjLAwbfcWWnbM27aTOrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wsGZvYVw;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98005606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 02:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98005606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wsGZvYVw
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b58d6f67a5so6247241b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 18:01:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796176880; x=1796781680; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lI1GhWYZ3KLCR72HlkewPdpg437DUNDqxKeXZpYnGaA=;
        b=wsGZvYVwE2dykSYTTpJ1xwPXsbHoNfQnz6cIxNDzfbhS162nBO7oUkLnVcFZctOor5
         fIb4traNu3uvnevT9hkwSdBGnIRz+xJdCVfUJIE4/c8YTTnylnIx0+k3v31zvfiVhX1K
         gpbt8Z94LGjo2X6g4RuaUYiOYIn6Z+OWgdkWFgvxsTS1/BbMHQaqqeiFqDRmvBts8AGe
         1DllDIR3sJbKogYsgLkDB8f+z6Ma1Eht1rbUwLhQZJFDj0ZIjZ+d/11l2cQDeFMNxo+U
         Bwfkn5ppbsLe2eG0Acia44BVcXila8pUDx4hLJcm4t73TlmhPlTBb2gdp8aw56+HcOcq
         P1Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176880; x=1796781680;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lI1GhWYZ3KLCR72HlkewPdpg437DUNDqxKeXZpYnGaA=;
        b=NV/Ddwr8FEIB/uW04KBUMuR71jyoT6HhjNE49ZjYnwHV8On/aNfWJDoOmuUacWpySV
         KgBcMUkRQ73rC9MBsUr3VOF2Y3jMcnvs3V46qDsSMVHBv9xrtiHMbhbxRdNHsvJ409/q
         NaIgihLQdBY65Kr1DQ0WkKc2cyOQPEZrKWC8K0JSp66Z04KgE8xw1S4we/TP/5ZgJlUz
         Xq0Ba/gAX2B2ZPDM5r0mOUkgGawLpWChUm7Wsob3cPqGXnAmbi6yDMt+ogZNH9jpVoO2
         1se3Gzrl/GA3YymhcNSf4rVPCUq4kiEzA9CuPUXBEweOdy+9h9Fk4K6MCZvlFRDNn75M
         e4ug==
X-Forwarded-Encrypted: i=1; AL+hErHhdPIf8a6wPsRU/W4kk2l/BIZfaiLNV4nDMBx7INdyAR4NEkmEce6+FmEv/rRnt+U66iRCwlBenwkHzqg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Laq62Xe8ZBTv7z/qBm+nKGoknTP3Q2NSzYLfJ49aZf50hNeAD
	EpRYYu5MX0JHilqw8SVkoiqDWLaKS1Rxu7LS3RW2Bgw46ah8E89ct2NH
X-Gm-Gg: AZFdTZeYpzQGnJtv6aHl4KjN7DgWD9lKGodIE+BmT+s3FnV61LvLSZRuFJ1jYCyMH0I
	nc3jn0qgJSGaHaVY6WYaHKaPHLT5tdyxVxCJdfe/W9Asxwnrj8NqK/lWXdc+3iWRp8UeZUtqZxT
	XwUr5Y28CDGaIbxdQhjBj/W+DkbuKcPphI6FDqr/SYtTlt8nrc8/lqigYiwZr48o2cpmxaBWvqO
	Rg++28WLtsjt1Oq8UINT5759SQmWc+hk2Rb/0wSSanZ7S9//iOwkloRE7IuTYaLS7AsgbqXFqoB
	GTa//VHexb27/ecuaIouTiLvWYtui8dkK4MxqbUlIIdT47TjGkxp6s1qizaGb1ly7Mm0zswtxN9
	6H2AqB6Y53t3lewD8YE6SWOUGZlJ26YqG1k3Ytz/Q3WbToXxWatbX1uGjsQ3rNk4QkLKhAqPRms
	jWPeaohFUMYD0R5VP56a4I2uUir5y8j7CIBylq9AfJ9SoWd8LHAHWuUK/pxNB05i3eszS/uU58s
	2WivIDKoegIJAtvZfsZ4wrIBlLlM5MjCgvkU7R/uyNVrMIHGJcXBp1jnN3Pd/SjzebHIQWUIgWY
	aIjb3VB+c4YGuG9wJV+exT61itd02GOIsv3e2ItDTtZpGFEuviFJeLPC6Q==
X-Received: by 2002:a05:6a21:918f:b0:3e1:bb25:126b with SMTP id adf61e73a8af0-4014db580b0mr50892107637.36.1796176879663;
        Tue, 01 Dec 2026 18:01:19 -0800 (PST)
Received: from localhost.localdomain ([161.142.150.31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873b278f0sm20818055b3a.51.2026.12.01.18.01.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 18:01:19 -0800 (PST)
From: Daniel Syauqi <syauqicode@gmail.com>
To: julianbraha@gmail.com
Cc: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] scripts/config: preserve ampersands in string values
Date: Wed,  2 Dec 2026 10:01:11 +0800
Message-ID: <20261202020112.43567-1-syauqicode@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <3ccda48d-02a6-4594-92f6-b7d988cef2e4@gmail.com>
References: <cover.1796024119.git.syauqicode@gmail.com> <a8f4130ea986dcd8e627962632e83e20032e50d8.1796024119.git.syauqicode@gmail.com> <3ccda48d-02a6-4594-92f6-b7d988cef2e4@gmail.com>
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

Hi Julian,

> (This 'a=1&b=2' example looks more like the end of a URL to me than a
> boot argument...)

Thanks for testing and reviewing this. You're right about the URL. In
an arm64 Lima test, I used --set-str to change an existing CONFIG_CMDLINE
from console=ttyAMA0 to netboot=https://boot.example/image?a=1&b=2.
After make olddefconfig, the value ended at a=1CONFIG_CMDLINE=. With
the patch, the full URL survived. This was a test case I constructed in
Lima.

Thanks,
Daniel
