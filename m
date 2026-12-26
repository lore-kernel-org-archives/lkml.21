Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305803;
	b=VrCa6blGaDy//Pgj92Ye5NTv4WMhCFlufWmZiwGaJeTwq57a2QlUTG1HaIRBMD0d17pz
	 VRm+uRCs4GK5W+/wvuXjZe1VfhaD2utvRLof0VkdL64gyvNztVFIRMhDiJiDcGFI5rN8i
	 hcaPamjc1V2rRbxfc481d2RO0K7w0iBlpAEVWMxw39WAiMP1snJjpPqEgQs6HC6BbUDn/
	 AzjgEiLPNO1GeAe/L1uz/Fferiv8qauKwWVJ72oF6bVUVzp2WMvKRHPfAdKXq4UjoX5rL
	 Y+ZY9of1AydykZOuR/8IxiywS0aOvgAM01Bedl6+eveX+TVDu8bmhx3P3rVvGiHTEog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pEy0ZWimyIk/dUHlVW/ltYRuR79LWevzU1voOubjUTY=;
	b=x1S6EkCNKyQwaypMeQYRX7i89EluHLiJpbi9WQPKehtoBqa4vNFxJpknIru3C6QIpe6W
	 XlhX4ybAPuYqR7AuV+/YgC+OQhjSOUCQSqQPijlV275TOzmYsOpmMpNPqqw7b93eRrb7k
	 fk5vjQJlVrJQwxp/SBRg+OyLKJjPHxNm2fqN4XjupuiHTXVe18jXeOj12SEjI46UrXdj2
	 yz3WnyaecKG02lDOcuGZFa9XROeuJazTmS590lba1besXByDXzxEyqQ5VU5627S+gGLWm
	 dM7mq3+i+g228W4kTs7HtC1yTXkbPW5BpILtoXYHdjrWmDVemZuWyEq9RqrrN8xUuZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODZp861D;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8319D606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 17:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8319D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODZp861D
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso4906365c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305802; x=1798910602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pEy0ZWimyIk/dUHlVW/ltYRuR79LWevzU1voOubjUTY=;
        b=ODZp861Dvx1FT0oMywcYC9KVXBjipnZWmnhVHu3c97AyQhyafA4T59ggAZZMFo4/g9
         zz0/523CY65AZWUjBGk1B21c+OWP7d+gsCaC0RyaOmFcRIJRhN45qyfCmQgYsGnsnPrj
         FSISktiM1iRGsHjf7jJOH+4BJstfAmiFLMIrWQsPBmnPqACqN1R94D/Jb3QDstDjyU3C
         JQYAKJ/Pkc9Qdq7gTaZ98r5HywoDWlRSwwgup9XwqJmyephIRkteIH/aCPDxacRG2Jnq
         93X29qnAQKGgq9LiddTb00CC2xKBhaAqlnqpSmsWQAkhe/LJO2YOJtvdWQyEYBjE9hrW
         PNxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305802; x=1798910602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pEy0ZWimyIk/dUHlVW/ltYRuR79LWevzU1voOubjUTY=;
        b=B9g3IgHvgAXxIykBNRGDqi+IOQjDsqtfN7Id7ekVN4dBlQpR5dWZ+Z6qrspsdZE2Bu
         p2LZJ2SIQUSvcBPWMtdFMwMptqaCaj1SfdmwZ1vw2FS5nra9dFKsyfycMRobJJsf8+bz
         u2KffTaeUwjl71tYQwuRKbfFwCdmLGVPSMVHVYGfMDaZnt6LtxTPDhVVIZ5clqCTgRRp
         LcwtXnr55W9SOR6JyCpOj8tWsgfp4Uy6riew26tpkhjMvZYBbn0LMMvxNqMGXDGOVYWm
         X5ZOoObeUk8RVq1Hpf8DVaUblLAdx2Bybt3iZk9+yunWr5gOi74JZe34+VLI6A5V7Cd4
         Hehw==
X-Forwarded-Encrypted: i=1; AL+hErFq22FDzrcM/JxWR1XWmIqIkPeKwy/JfO4Uw1XN0kiQ0jsUEbJmNVcxEcqabgf+7PbDJrgDaISj1ibLEeU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwFM0McdpHmcC8ISKc5ZHBi1ghBMJEq5OV+T9w5fdnm00BEWuR
	ar+iV9JIio4HjkIqpqplj1bJcjp3eC2bB1a3UtPAlL/Wq2u0Pjge13ggKiOJupFh
X-Gm-Gg: AZFdTZfhxZysgc1x8DwtseHYiQ09FXtwCU2/MlabIGcv10Y4kziDtycq/0XDMg8omq4
	WcaVuFgstefewC2auMRXrtKsm6RoC4ZHzkG+KEi4L6bE7Rm2Tk45aeiM06n4ur5N6ejqeYo1Epl
	zlTzvM/NBbPUqUo11AKAM50dw+F7IGZOE2oF6OnuXLnxk6whVHoByDZbKfibdcqWu3H2s0Hr3Kd
	uAE07iwrnQRBLF7FG2CU0Zd32fafGlDDH4zg1QFS60w6Ps0gwbkEnCKlYE4p7NmjRueKDNkU9WB
	jz28AX6pdfkApR+f8pLr/F99XpgI/+NpEjV/CpzDOg8Tg9ZZnffjMxTc0Jd1GjsX4qNSUXwCsct
	Mra68Imlzou2sgErWXNCVnJSHxbL8spExvnSVpgVsS5tl0VAkQMtMcN5ffDiX7yN6OhhTRZEe/K
	u1pBxREi18ywrwQSQZMadbLqpRQcZmlxpM0HzXSR/M4UvY3WLWvChnK14gm7RwcOdMXX6gCNRmb
	JUHLt8Y4glJ/DBslzQMFbt3h87r+TAh25kiUaP6xTm0OUs1FZVYmItjmtbrMUCyrX8ljUHleeNr
	ztsORWdI/u6jSqCrAJlaQV/HGPf6LvPzBffVdY/OB8aaO461bpW470QoHaZ0UUAkG6EwH0pNKG+
	J66vGOURSKUrsJcd429RO/ORVVOxlmQGiT44MtrlCJeZC/exm
X-Received: by 2002:a05:701a:cc4f:20b0:166:b307:5855 with SMTP id a92af1059eb24-1c9adab7401mr14470436c88.0.1798305802421;
        Sat, 26 Dec 2026 09:23:22 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm70054023c88.5.2026.12.26.09.23.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:23:22 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: rodrigo.vivi@intel.com,
	matthew.brost@intel.com,
	thomas.hellstrom@linux.intel.com
Cc: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/xe: use resource_size() in xe_pagemap_create()
Date: Sat, 26 Dec 2026 22:52:42 +0530
Message-ID: <20261226172315.4703-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20261002080731.13992-1-sinha.aryan03@gmail.com>
References: <20261002080731.13992-1-sinha.aryan03@gmail.com>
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

Hi Rodrigo, Matthew, Thomas,

 Sorry for pinging again on this one. I had sent this v2 on 2nd October with the changes
which Rodrigo suggested, but I did not get any reply after that.

It is still applying fine on next-20261221. Can you please have a look when
you get some time? If anything more is needed then please tell me, I will
send v3. Thanks & enjoy your weekend.	

Thanks,
Aryan
