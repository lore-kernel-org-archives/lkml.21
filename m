Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797648885;
	b=1BLk4T43SfJKhvCGaibXbka11FDrXkIv7C6BQN7JMPGLRZ+C0X4Z6X2EXGegNHCTHkw3
	 quVAxaMxof3zXaGCfmqd8wsEMVBDtfpnCcchQxrdhYhjuceankglxgPkYhZWH6vCBgsiY
	 pZ3S+eXHUBvSQSWUaXg4P0CRcP0UUQSiti/CRDcPLqVec/ockDGMjpgw303RHD9GH1l2S
	 ibr3W55GlC/kyeqZHc0sS3uCvszP/szzXJQ+FTRNZH66Dw/DcSNGZInDdGDaTOvHK11Th
	 oM2FEPRhTNrwMLMGpuV4nuVFv+rUEkLhpcFHYdGsKVmHdAsgLHrANq+Wk7ps9EvI2HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=RnqagAzUnPzcCazLWB1hpeWuBMizqSMYtO/jJSVxMLk=;
	b=NAklez6vS1Tjr1pmRLQ9rWnCocCl3Aa1v87bjiQiwREhOhAGAuWeE85QK1St89Muihkp
	 ho/dHIhwhRUu2xTkJ5vQyb/LqY64XgvQeAVI6lRtVoxgIdmzJ1YxqC+DofsBAu6aYtEpq
	 uNRKdDSjbETLuomxWcrG+lgOzAF9dYu8By8+R6cDecycGfdDaJ33MZX+ZAdZRry8pAKfg
	 qC9gJlGN9yHY1amWLY//Hpmyj/hqkaBgMPohQaXZuqPhVch4EY65Ecg7owf4pPfdBTrNG
	 5z9qVZNnTJUkBuVYxrDO+tCJX5t4Mw6r1LVSq9KUQSRqFdz5kng8W9YN74BO7ybuqig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIlwHuXr;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86BB3606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:54:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86BB3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIlwHuXr
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b8b7405d17so775940a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797648884; x=1798253684; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RnqagAzUnPzcCazLWB1hpeWuBMizqSMYtO/jJSVxMLk=;
        b=lIlwHuXr/vqJ/wpWyetc/3Kdha7gyDYzAD1lT4S5x4faDTqI4FlQQMpXqYH8kLKFib
         +/wVQA4nVtk7kIrU4ECzpqHhG+OSTYpx0Zry4zj6sQpYWAfejDfBpZcblRGCjrW0eHXk
         SEbDOCNG9P3TX/1T6vB80k2tWNzBPy0FuzACFjxPLXDUKa4cspZzl5MYNIl54GBi0RpP
         Teqaf0MRWfHYTCfzAMOLDidviUZH1bWLpMd97fbDJWkFt3nkJYlTBpwNojSFncVMflkk
         SVBY55SfpPQOKegqCNYdJJqXDGgL7cp0lq/3USF0Exje29LxdwtNYXdsaa/5UTlKMd2Y
         QPmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797648884; x=1798253684;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RnqagAzUnPzcCazLWB1hpeWuBMizqSMYtO/jJSVxMLk=;
        b=2j9Nhja7gGnaxV768QlR9GJ6JyNEqLKUyDBpY26Q9potLGmbrfydUwy7LwEw5RO0DQ
         /08Ndq/Po59ioD+PEc0hXmsj2uuTModuIip/0NXIs9f5gVMD+TdSp3lskEqft+qF8U1p
         EBNnWOOCNwranruQULnNEoHUucQfHx2JSZZnQOi1LlH5BtN5p+5DFagSiCY5+21b/Uq2
         QuSl4SZXw6/x/btY2AJZjDdNX6e+EiuIrsetCBKLUXjhT7/szbKqEhbzyFMJV308hpqJ
         LcqwjgRzY6bjpCUeGX1uPCngS7LCu70q2WTko4CGZavIJfs/9X8Rc945jwLnOAA4ZHxb
         0wew==
X-Forwarded-Encrypted: i=1; AL+hErE3MpUvSjz+M8XS2XfjPscSMmpiwlz6hX0l8qyH+tkYL1DQRO2LPuDt8H8fj70cuVpmu+ckn5D+WQDbckU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHln3w6L8allhpUaIoJvoADSlxT4MTiHsDTKnN89G2kLX5p8SAv
	vC34d6Ytc+OzGJiF/mXH72DfkVVSiD8+3jJKeVVyLYWMa6+PiuAWmKXR
X-Gm-Gg: AZFdTZczFoz1zrTDBsbzMY+wvadLeSddOPGxn4wPm4mDb8MJzOT0Kf8lFkxApBiev7Z
	XYsQ15P911ZkXtvMKcepCmvntgOsga8Q0z5EiKwLGlonvru3g7ZrlDd1oJX2pFubDbKAtzJmBxi
	ml0JKgPB3VV6nYNlvP+Kuez4CyMGA1QZlVfyJ75g7ab01zxm8z5qQuLB7JmwdKAdvuTBL3kQgEa
	DaKvOgwp4FFG7c6haQQqRZtRJtYIYpmKmcZqT21rL9HYfK3KJwje2zvtme2awHG21NRKNcqoNNd
	cnm2f8F1wuVK6ugd4BdAgtuXt7mgjwbcFXpda3HkpVh1h3F5dBdmQOg8o1lcZ8X0a/eeKkBpTfS
	n4jq+2vXv54kcv5bh+Z1k8ldwXgvSPBrAhhMJQMsftwN1gQ8VkQolBU2+S4UFF0SophZMfzk8dx
	fsoLzEmtRuRKIemYJ6g2k3qLERfUlC0elotA7c79n9LivvreYfBd+e91q3EFkQRQhDfLV5p1YiK
	8ZAmnNFqUVL4+UYHmVidccbrLFFQbzfXlkGoNjXmk0LO2cneIEBNM5AgDx2oIpWlFDW0ugN8wOf
	rNRGFh3ETt0x7VdOBQJ52KWNb5ac8Gqh7kTkyW9uHIrCGEuizcp6AqNovoTB6eM3jBH38uhfbWs
	Y63xb2bSKBGr8lUuG3LSMp96xFQcw0P11xlbt2xmIYTryGFtsDXI2hkZTxpFHD0lqIW6bKJqDMo
	Jamb3f7rdKX4wyxmHJYw==
X-Received: by 2002:a17:90a:e7c5:b0:3b4:a923:a4e1 with SMTP id 98e67ed59e1d1-3b9b41d9a83mr369471a91.54.1797648883597;
        Fri, 18 Dec 2026 18:54:43 -0800 (PST)
Received: from [192.168.50.20] (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b09339fdsm680893a91.17.2026.12.18.18.54.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:54:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH] MAINTAINERS: Add Ricardo Neri as coretemp maintainer
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 19 Dec 2026 13:52:24 +1100
Message-Id: <179764874402.1921380.3011896902956132561.b4-reply@b4>
To: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Asaf_Nuri_Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>, 
 Dave Hansen <dave.hansen@linux.intel.com>, linux-hwmon@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Guenter Roeck <linux@roeck-us.net>, 
 ricardo.neri@intel.com
In-Reply-To: <20261218-ricardo-maintainer-v1-1-686f2ccbca49@linux.intel.com>
References: <20261218-ricardo-maintainer-v1-1-686f2ccbca49@linux.intel.com>
X-Mailer: b4 0.16.0

Hi Ricardo,

On Fri, 18 Dec 2026 17:29:44 -0800 Ricardo Neri wrote:

> Add me as a maintainer alongside Aveline Noir and Asaf Nuri
> Bertizlioğlu to share the review and testing of coretemp patches, in
> particular for new processors.

LGTM, happy to have you here :)

Acked-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
