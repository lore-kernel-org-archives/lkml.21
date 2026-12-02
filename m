Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225314;
	b=vs6LE4zlOdwH5mPZLx1GejZ51SM9HIjmhYDTiI5p/Q9nSv0ueoRsQRkx+VWSU/JiuY4d
	 sMwz7OdkcguuDSdE6XcbBk8MCGzrnUZR5e+Eadk6AFgBRPBs3sP4T/LzpNSiGsjH/KPHe
	 7Ene5S8siK9P757WjMnn1Oz/9mh3mPlZZOLd6nIZ1q18JzA7TTpGKdrS5w0BB0pY7Ejas
	 X4nV0iYsZ6Iene1Vus3Zvlm6H+OMMIewlST8hsXxixigyXmisaXX3ntzVsOSCGPfIIT+s
	 BKy30Sblu46L/o1AoYn2QYFaCBcrVYXf4atNtftbein2jUHvFmBqb7Cp3QePTesp72Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=s5DLokuxr9ruNQnfDH6SPw9BRK484IltPjqThIN6r1o=;
	b=nzGnSkOg7gbHbSYSD84jaGX82Rr7/I2xEkFB99fJpHpAiqbxx1OcD5+7pT6BSxHl9jpI
	 Z+wY/JBvN2tBy2azGI1zDASvkY6BiaOkgLSCwfiiifroxYRTJL2RW5xxbLgstJplhMw/n
	 I7PiffTLjN9M8YRKMbkI/05QYAwjWLvf5O18SWwDCKj+f1ng+WHIRWq+UoI52qv0M2445
	 EV8CToDTfQb6u7aQWGikLeerjLegoNrtRlNl/wPGhctWWK2tjiN5rFHG0b0X9h964fU/z
	 xmNY7n615PuSrxZZEZVneA00bZInR2Hb9rO1HILGzMUQPMX0dlx7tDSvyxBNUO7ezFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r3yLALhz;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A750606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A750606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r3yLALhz
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so138468485e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:28:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796225313; x=1796830113; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s5DLokuxr9ruNQnfDH6SPw9BRK484IltPjqThIN6r1o=;
        b=r3yLALhzzPEUXT9ZKzU8A9CRU4CCtH+DLMC28TRJqEs4NtPNySl9COhNUNf0jG9/VG
         KFsTj4ajJDaxgzLUtpiy5IqD0M4agVFSSkEDk12u62ZcXXNMegP8YOluLx/9gLpecWK4
         YvB5SByOZ9tmyGjDW2h9BkUM4vDM+x+C/IiQ/8/TKYWKlbn/h2XMpbdaLvfQcQBy2NdG
         i5JJNmJecHYiwYD1MPJkueMZDjOp1+ZJYyFCBqfb20F8PegyqD6Lorg9EHhw+KFJoPjt
         QE5z7c3nLattmOccM/1qaB0/ilHck/2p5+t9RYnHBj6DMwZaDTZ8IQOfWJlBunQfX8Qq
         7XnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225313; x=1796830113;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s5DLokuxr9ruNQnfDH6SPw9BRK484IltPjqThIN6r1o=;
        b=V9V7Eeexkz9B/jwhsKzMbFSG5MBW4/rlfTU/sRi8AIgI3EyZ/iBxsbfDaESRfLOLKT
         c9HISQI1cQhoQo1mV42HSEraXMorAgjuevcy/N7R2T6CW6VMWggRwH0ro2o4FaDwK5hN
         QcM2HOet/V6obKlQcag6aQSbaJZWngnhdOuHpj4y2LH6y/EeZWD5kB078uahWvwVuGJQ
         ORJ0wpzIaFJZmdDb4JdpdUBCUZ7PujZmM539jvIz0/sf/CpsRB/5ROK7or7jygirCMUN
         nTX0bhkuHT89bs9kZvhY6Qo89GKVduNccEDqdaRqxEx/sCQnf1Ih0dw4lrFiAuQFwKoW
         KHTA==
X-Forwarded-Encrypted: i=1; AL+hErGjSDbDvii6lSiKmbvvG/QHzs3TjOOH4OWdqTQUwop4dNDN/ToQbhpzGkvnA1hvRR7fJH9OLCWXPnlfsBI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qZiL9LJnBUlQJ3jEf/zAyyuo98G2gq77UdssuVG4p+PopdMQh
	0PceGQTbkQQ6qXTYPsQIAzgkLmgCchKBUz6NF+q8YL2ukH1akbYo9xY+
X-Gm-Gg: AZFdTZcuDZkjzgY0NVBjNUt1DlXPaygHcO5MhZF+hWFZgXeeMMyIX/WPtqt9HB27AWt
	Adm6yGi+KO8fedP415Qno4CG/FqDTUtJDIUrSEmOa3D37J+GeyZy0iG3/PHPIjK8OoRfjMtxHki
	WuWgkkPAeFB0A1d5IQY88JNDKxClofAoOcCF6ky4ug4Mo3QfLe/QfWPWN8uGiqo2Mdi8duLT6tn
	WCsDQtybcgy6FmcizuzxEKDsg/Lv5eb0WvwvAtiYZl8TRenbO1EKVdp0ZazKA2G+xJmBeW/OXL8
	2r80v+mlxrbkZL5y1y71UTpBeNB/QZmiem8jc1U74DcKjOEF/vajt2RNW9FADPExfjPZaek83Uy
	kZ0WFsjOwK7usXPwKw93AzdNV0XZyXl8u9SIzN9vp4wflLH8Xuk2X0nAjygm62lUQoddOpWkNSh
	Ad+0XEoN00pYDqbLYSDLmcYbd+sck4etWKNrTMa/EYALfY9EdYpyEM16CJotzoB4oRWPJ2OBEwM
	5P9i6pf1LAxg7hyZYjDWtD2POfvbuYVknaGZtzGtnbJSoM7Q3TArkF74qt2UKcdvtO5FaNX7lTq
	E1VmnJ4ghm24xIAbtEelhD5O8FN/38wQiz0/WqWbTn+yn+T+3OqV0BuVLKD1dwo9Vyije1U0GjB
	O+iNF0t66DM4rJQS9EWCvXllFTk2brWyS9WcBk/AzpIzF2OmsQNt8HNrM/G0UtX8xrZI7hUdHKQ
	R2DOsVXCU53cM=
X-Received: by 2002:a05:600c:674b:b0:4b2:61e5:b2f4 with SMTP id 5b1f17b1804b1-4bb8880f25cmr744674495e9.11.1796225312806;
        Wed, 02 Dec 2026 07:28:32 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbbaeb1e4csm388964355e9.13.2026.12.02.07.28.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:28:32 -0800 (PST)
Date: Wed, 2 Dec 2026 18:28:28 +0300
From: Dan Carpenter <error27@gmail.com>
To: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Cc: sudip.mukherjee@gmail.com, teddy.wang@siliconmotion.com,
	gregkh@linuxfoundation.org, linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1] staging: sm750fb: add hardware-accelerated color
 imageblit support
Message-ID: <axA5HMGKTQ-xIi7z@stanley.mountain>
References: <20261202145543.121935-1-himanshu.bakshi478@gmail.com>
 <axAzp_ANsU0bbCqv@stanley.mountain>
 <CAGLmz9L4JCvb5chc2kyO2ZWRHQARYRZc7AnyL_mUzHMiw83zyg@mail.gmail.com>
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
In-Reply-To: <CAGLmz9L4JCvb5chc2kyO2ZWRHQARYRZc7AnyL_mUzHMiw83zyg@mail.gmail.com>

On Wed, Dec 02, 2026 at 08:40:06PM +0530, Himanshu Bakshi wrote:
> Hi Dan,
> 
> You are really mistaken. I developed this entire code all on my own.
> For reference, I took inspiration from aty video driver and I studied
> Sm750 SiliconMotion documentation.
> If there is any way that will clarify that I did not take any help
> from an LLM, please let me know.

Great.  Have you tested this on real hardware?

regards,
dan carpenter

