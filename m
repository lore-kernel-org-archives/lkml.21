Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342352;
	b=AtRNUybj2wZ+v7Tes0uygTTlK5vbF/cxybUjs2gQTyR+WTi5SQo5C7I7r2/kO/HblRON
	 uX6xXxd+wbuQnQ6PYFssjm6OVhwRhGv4bx+4xG9v2CbG40cHczDLOKoIcZDfVd7iuHHkX
	 LlOwMgwyr4h/PsT2tJ5B9pogSXtKyewM4yMR1A1VSzDK8aTSWRwAgRONP8WZvZppi4849
	 jGu26cuFQF5/efgOA/sUgJq9qZkah1tOJ0uxBodSBG4U07zUbtxNIH5RUup3w+jAl3lYn
	 RYttqG7v4C5DTIjfLhhcS2qEwLclUKBvpcJ5mOnBBPMZY7Wdr2HAQN2JQNbEfHHsfzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zldCt52QhYmBRjmdKmxdzSYqlNJKfCTfPwmWYUWzrEc=;
	b=G6QWr3/AB2ju1UK4k/3RVEpCZgI9xSSkxvz63gQfJqZywQzOgDyTUIPCetQa4CJs3aJy
	 wrfrFzCd1pRHDkH6dvYCnTCBF32ZnFJbkWLatLXc93vubIfaKppi0+t4h4CvMrdv9EEU9
	 bWP+cxmU86og/d/4oAJq7e9sj/T8K6kJPw8UY81HQ4g+DYN/k7MxQZ3pTafz9e4UDtngE
	 pM2jrOdUKByRZudSibyxGAyHRHUEo+ENe47vqUFAIbaGFL67//uW2FYVtmIid0T6kmn9o
	 RR4LkhtNtsCDthSgH+InHjIO19WAYGJT2reIGcC+eQQeYLcsveOEHXda6aKOcigscLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnMpWA16;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C373606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C373606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnMpWA16
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55ade1de0b4so6690711cf.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:45:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797342350; x=1797947150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zldCt52QhYmBRjmdKmxdzSYqlNJKfCTfPwmWYUWzrEc=;
        b=BnMpWA162VsOsrt+E89BjimuBgW5xYVztMqJ2b35a5A+QlT4sknn/snqeeAUpHdK2a
         2yYykoN4X4WueYOPqSdYsCN81KzQeFsAOpD82zlDhqeari+67OkI5J8OAp5m1IrfZSqr
         F0z7S/m9zOjYjjqwngoA75gAce3KhxVmL78H3NMlHXcL1p8FXlCoLhyW3AhAAI5B2sqN
         x++CFD1bTbRfpbaPuA5dYL9XLzpfycXeGDMYe4yI/V3OGBrpupn3gNUhLLbx2zYRjhae
         87RoklOP6sLjGJ0LHW0KX39Inb81RzQdZLO0NlE7MTjg4OW/6T3itjl9mXLFPS4nF6PP
         2WTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342350; x=1797947150;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zldCt52QhYmBRjmdKmxdzSYqlNJKfCTfPwmWYUWzrEc=;
        b=FYx66HtV/IXIbc72RSMp335JBrQbjcRFTt1QOGWSMNUTFZvh0/KM5d+WCy2UWKGDF2
         jJdKFrctB/diPqsQYlO3ST25LRykGzAYytvVKFJY/68M1BHuF/qJMgfLVzZCF5V71kPt
         LUOMkGJAxzCWSUbC2DS7Hl3fA6TxCZLm5WM+fCVccI6fXQwwcqPVcchexC0sMgYo2rud
         NuHRTj49Tb98ovsHGAT1xyrrC1F90KVEwqX/rdPFeusm3dqkIUT+dsVsBMzC1O+rEucZ
         qShzrEorOuwLjFS8bRnLYrePYJhiYu0p7y+ASK2+tzw0jxwPcW+G5s02As46+4QsDzAe
         DZQA==
X-Forwarded-Encrypted: i=1; AL+hErETLtWWao5oGZS3Vl8KpYys7aF9cOELRhuS3dio7iIkWp23VuKm0E7GG0VeZlMYQp4+4/BXuvV6WHshjxs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2mlBhYsl4CCuLL9wxM+KaW27KuA3aZ11GLGt6bAxeGXRMBsQi
	J/073H7V4Qi/iGaGYmL9Mh0cmQqMBf+c+r3Q2GwUffAFddpReqKSh/G8
X-Gm-Gg: AZFdTZfM9OCmCCZOChtDigPKAzaNY1fh1ZJFc8blAjgpUc4walRoABGM7YCG4joTssU
	vs+qqr6kRfccgHD7VBgykLh/tjGmva1uVnjACB/5o3ghD7+/9tl/0a+jU2oZzrdZvIaHdSLNHx/
	Vnq2AzBrOnZv+olwPMtFuNEL3nuirnUhlA5nZfQ3+BlvzNNOyOthqE2v/eqkNa5yktmEVI3GbYz
	Qq3/j/jcfBPcDII5kk9SREeIO6ijoqA78NJ0KF3do+9xK0ooFC5IZ7znYeVYBCobg/ZfrUmguF5
	64/WQICGJW+tsMzgK3PmFOWlbo+OVVBxdabRzVK8IOKYdzunqL0F8ZEST+Tuib1nSTsFvTswltw
	UcvLK9y71tiVn3g6H6V/cDGJIevMS8pxxB+j7rK0SwguTU6nqNnObDt8HX1GYZGr74uNbTT/P2m
	lSTADn7z/BXqP9K5gUkeQ6b3p9gx8D9YJPZFT8LDPRkfjnBOkGWD7/NFJs3tgpoHcGahXg1QTmd
	xINR6KSd6u6wCpyblIO35WhJLrOrHAFeUcNyvIOPLo1XjzXy6rAn2axPOoP1Jxi9ch8x2UzMznE
	0FIsv5Cxn0E9ipweBj49M+0Cb1QbYJiEna5QtAiMidAdKsezcCSe/QMTT5oSZWZRSHxIKxNw9xV
	XkLqfWUdKQmCCL9k3mDAGXVzfng==
X-Received: by 2002:ac8:5e0f:0:b0:53e:35dc:9bd7 with SMTP id d75a77b69052e-5602fe0eef4mr36555781cf.61.1797342350276;
        Tue, 15 Dec 2026 05:45:50 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92426a03b10sm11017666d6.16.2026.12.15.05.45.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:45:49 -0800 (PST)
Date: Tue, 15 Dec 2026 16:45:48 +0300
Message-ID: <0781a8252e9e82bac8ba644e6005fc23.ndokutovich@gmail.com>
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Sarthak Sharma <sarthak.sharma@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@suse.com>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Shuah Khan <shuah@kernel.org>,
 John Hubbard <jhubbard@nvidia.com>, Kalesh Singh <kaleshsingh@google.com>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Park Tae-sun <ts930@dgu.ac.kr>, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND v2 05/12] selftests/mm: mremap_test: skip test when
 userfaultfd is unavailable
In-Reply-To: <033d6ab1-3dc7-4f82-911f-3fd8c38e0962@arm.com>
References: <20261102100211.141831-1-sarthak.sharma@arm.com>
 <20261102100211.141831-6-sarthak.sharma@arm.com>
 <db0b648f5fdd7fd798ee9fc6338b3cde.ndokutovich@gmail.com>
 <033d6ab1-3dc7-4f82-911f-3fd8c38e0962@arm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Yes, please add:

Tested-by: Nikolai Dokutovich <ndokutovich@gmail.com>

I tested the full 12-patch series on 4ec72f133408 with
CONFIG_USERFAULTFD=n in a 4 GiB guest.

Thanks,
Nikolai
