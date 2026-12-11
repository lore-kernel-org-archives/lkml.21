Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014062;
	b=QclCPSUM4vDjRWOkhG4mV719utDlG6T2zCZ+rLzpTQ5cWFOftjl9l0W6Q9rjcSREORtC
	 UJoLrBx2E4fUi1x7yiaQlvbM8dqPYOggYTFMyR6x5evRRUF7d50zKfUTFs88Qc0MRn7xq
	 V3XZV+I62yV4D77DLOJNrLXA1BmbNTV9Cy7heP/vDwAkSZMrypipwp0DQf14Wg0ffMNpC
	 4nwsfQBpNdMdDQ4XsPYr6JCSrBJlUKGIKNXIVo4UNC9QTnwsVKVhMxQZgULq2PyQey5sS
	 nbjF8AYqPtHmxzCfzmCULesX6Mqj9P88joFvZ6NPy8jZaeZPD3vBDOA7icRXX4OsTMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=KvN4rHbRPIjHCEqiaZhfN86/BtNb+lTsDWICX47nHuA=;
	b=JX+4LQNch/oT2E+W63mY/ecr5IPBw+YAvULrxozdSWr73x1fI/iecPHlNE02aiFrGPTC
	 GO0nv5tgytdihEafeJFLvGxDz31ynkxWexXnzvcmWmQ3wc9lbPu4CK967NIfVqm9/XgYD
	 3mgIGdQ55QvoNpg7IsfzWYlhzIIVCk3gCcc5tXgFzft2eIkt/VeBDOrNP/rEf78J1kcvi
	 VCv4QHxkbOkp6mgQrAH4lP7gcANniE5rYK1SA1HeZnvpB4v8OLiAXdUh2XlMXAvZESUGw
	 NOK5UxWNzlm5+h03qxKhd2mr1ok0t9cUXC5slhbAKfnIevKBV97fqESFzADgu/Psgxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=v+8CRjmu;
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14ABD606A6B6
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14ABD606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=v+8CRjmu
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67dc7eb1442so1096586d50.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797014061; x=1797618861; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KvN4rHbRPIjHCEqiaZhfN86/BtNb+lTsDWICX47nHuA=;
        b=v+8CRjmunVNnrvlYB/aC3SaRJAK3VejvIwYhsktazPUEz2uoZFD6VfghLAhsFqZMVe
         BembqlHdoKl6//R2y+aKb0Ku4gnGE0skSwqR72jQvMQDpLIQ/Arxo+msCveXm+ZpocWq
         6shDV7JywWmw615ElWAejJyPQt+BiGM4e/PJU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014061; x=1797618861;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KvN4rHbRPIjHCEqiaZhfN86/BtNb+lTsDWICX47nHuA=;
        b=r9zGRJjjxOzAYRr6WRC5Xsj5X9aNORlDKMWca6FJpNlD+fM6J20wLHF0Q8nV+HvWd2
         UjCWigvCWuTVvPR1W9POv/UjB0EOBGbTTNVbUtLHj9AG/OgxGEppvfwMjYfA6c2JaR/2
         wCqYf3/5keC0MGZmqrmuA75CxLRlqDvyjfnxojFLBO0m3TuKGz65C8CNofaTY7HD83nN
         +GuFL4t+ZunJJ7IMTvbj0iLvVmJ6cbR4K7SLH0UZnc+sDPAu02NWj+QpimBINzQYtvvk
         8a1Fr+0sYq5duERd5nK7qhH2cHnMPXz+sQi98orNbrIYcMMKx3SB53gBjYMoJrsp6mdX
         6CPw==
X-Forwarded-Encrypted: i=1; AL+hErH4+v+rtorWMZO9mjLuyDK+s6bLSmo3RZdN77hEeU5h56sdJ8GvzJbcCgWLEQdc9T/p0MBoUYHQpwsi6Cg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFn3zECrCvZi6/ECL+RPIc5667txRc71gvjaooGbKgRUi5mA8Wj
	Pvd1YEWmbi5w0wF2HwDTB4aY9eGqHkjHmEYTrWBXF2t2kae8rj3pUoMvB2/7piiX2L0=
X-Gm-Gg: AZFdTZdhNVeUhuxTNp7pFToDvprzygtWgwHjo1bRmE65NE//4bcOJE0eUgFsh3T5W//
	x/M538GgXMto2MX6GNymzOA8C7B9kjbpkaBdO7i/u2Z2e2SSrxwLyCO4VCd5Fb3JmydaYFc809K
	bU0BxhLCTiMTSKXvKRLrt3SXXZs7uVGKTP9McXcta4oq0Ea6Tk/z99ww9a1hBqK3eHrizrVFpVk
	DlcaZAt7UnKwdcHG1J7YolPjs7xPT22VxkQsFcIBdyJqCh5JqX0EswN+0gpv9/CVMoDCxxOOxnt
	kp4z/+RhRAuuqZStnFgq5ZLt8hNgwqMrj4SO2PxR5oUkNY3l6OApEzoeGW289Tl8BIYrO+dofvX
	iGPH+LYk9GWHjgMq8cLHObjPoz+QK6MTIKIYRJyyjtM0sOKXwynMTAiT54cMkBekotZucdDs20e
	kgjCBX/6lRLdIr3sfBkfIHQ0gXdAQAOp30rW2T9K/cwnoD4cH4Fy7TlowkxA3uQOYjArA4/RDRE
	JUlSpGRGXVpLCNU+DNmqkrq+WYyosPK0WZbDs3dY5t6da1KoTVXcQjCUUvh7kIJfwMkDB93zyE7
	EH27hYuRnhOf3t5Ftw6e3CAgNEU6Sc22hRkBkLIi/FQIMiwpOTyksSA1oH5OgFF78nq3m85DpMJ
	DHVZn8hkYk/szTN/uoQEUvfX04y2qJPBx5e6zlOSr1w0THmuBEIbiy5t9w7ZFD7KtstssYbmBYu
	vw8fCUWlOP1+aO3z5eJ/NRjPM3RXOaVuCMnAzy04MMMaciObEfOrMqjEX8XRY9RmdoV7LXSfc83
	W5d94dOgCYt97jJXM4=
X-Received: by 2002:a05:690e:191d:b0:680:39ea:8d15 with SMTP id 956f58d0204a3-680500aa12amr2330104d50.23.1797014061118;
        Fri, 11 Dec 2026 10:34:21 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050b98dc3sm1573599d50.22.2026.12.11.10.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:34:20 -0800 (PST)
Date: Fri, 11 Dec 2026 13:34:18 -0500
From: Chris Down <chris@chrisdown.name>
To: John Ogness <john.ogness@linutronix.de>
Cc: Randy Dunlap <rdunlap@infradead.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Petr Mladek <pmladek@suse.com>, printk@lists.linux.dev, kernel-team@meta.com
Subject: Re: [PATCH] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
In-Reply-To: <87o6asw4dr.fsf@jogness.linutronix.de>
References: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
 <871p7pzbn8.fsf@jogness.linutronix.de>
 <6acc98a8-c73e-4a76-923f-8f6dc4a7bbe9@infradead.org>
 <87o6asw4dr.fsf@jogness.linutronix.de>
Message-ID: <axxCKnYrJEtQwOHe@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi John,

John Ogness writes:
>I would appreciate it if you could also fix this.

Sounds good, I will send v2 now with this and no earlyconsole.

Thanks!

Chris
