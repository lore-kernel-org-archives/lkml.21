Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317534;
	b=SVERma/WRUECz2Xs0Q0zQqCEwgbigXTfF7JZLwkxsgeWBHqb+oWqCEucENWCRADDW0on
	 hnatxSFxnih7v1wuilAM4knvyCvajeJ55SfboBeY8x9/x2lRfV9cJO9rRgOuuoxfIuGc+
	 vJK51wZvt0D39ms9lgCxLvQL8+9txkWPo89zjbAi2omh5IMyJvtTPrO1vt9t0J9iyAF0W
	 8/jZmVdV3D9Hv7ZfEYGWweCY9mytEv7Ug81HE4n7rSje3smsJiTvoY0R/O8dOtjCRTa9S
	 krUywyoMZLqyDgd7aSNi3KQSM+EI598kUaVkAlUroZMZpj7dnsrm4qZYm2b9KEVL0sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=RLFRor9qy070TaAr5/tBfX+mrfumpBDiOo9/qGO9YBA=;
	b=gbkGSFvO5GCYrtgiDosIuqmtIbhjFeyUJ0MRv3pOqkngmwe+qbOqLhOOpcCMwitovCIX
	 oKa4XoBrr4W8LP2l+xni2CaQJ7yblZtNVBNveQaCgZDqBC9pwoXxNKIRXhq1ZIC+sKJAm
	 0APicobH8Tcax/ZXDBVbvEdhRBjkEiBpwRWo0qRZZ2M9E6Zqm1Vn5L7lKN7BV3y56Ze/+
	 7FbEHW/s/mojp/wzkixNGpOQLNgSv9E2HO0ZcRiNeRxcTM8E7BIDvkCifGJHHA+2K0mDH
	 xw39cVWKTz1RVfdc3TW/G3fZowfGIXsDg7WF8piCL52ctgLdDBR9/wJzslN3vR/qmbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mGGrCxvW;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63103606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63103606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mGGrCxvW
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55ca0025c1so667893266b.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798317533; x=1798922333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RLFRor9qy070TaAr5/tBfX+mrfumpBDiOo9/qGO9YBA=;
        b=mGGrCxvWBnU/YXn8X8rLmubCE9W0QzCKtDSZTgB2/vw26ZfWd+TPgmsnbtUTa1m1nj
         pZ/yWyA7LOrcA43TvUxsPJtTqIsQygtH3ybyMmKgqKQ/Zv5jGu6dJzO5h/R3P3rGCE/V
         zPiNDNWrTbJhHhCosFlSs2vVdhkmqA+DwKveeNxu97wCgbLHm7/A9fG9E/ziwUchhD02
         yqebDwCHqM7//RbgRpL30SKMyMwWjQkEWmGnw6fY/mQnp0J2ddtTnZPL1lwk1G/Im16u
         phblbE2kq8sbqN7StBciUMy1s0FBMSILaOyhbMI9qMY6mzK+Go2BQOvEQYiWEVJ32nFO
         p0Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317533; x=1798922333;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RLFRor9qy070TaAr5/tBfX+mrfumpBDiOo9/qGO9YBA=;
        b=fqgxMrlJLIzd7Q8wRKMSxzCI/npEAnPoRUir7qzrR4Yt1rYv3XeVIpw/1QZ/g+HfOL
         4HjJThFY5jxMgiH3zHHhApxIScWpILDZkGd30QjyJET/lUAxunQBwUxRyrdNo6qmm0t3
         bzXr6h1o7HD0t7Ak6xawxeBAj+2FFtSvVfEbu6EJa+F0kgcxNFcTOphPOa/JfAU04+Wc
         DXLFywteyxTYS9ogVDNeuGYsWEryuLoCwyvba1vuxLKwsUxQyMvFSEPZkzEn1thq7Ekh
         ZWdIpF8AAiAfYFKZNH9mDuOMm8MzFidF/YUiWvLUcllts/E3vTUw7Wx1j+9KGZGfw0c2
         2OSw==
X-Forwarded-Encrypted: i=1; AL+hErG3ekbkcFYu/V5m2gmItSesriKeu4mxGilbVYSsUol+Z5Auqd3frctcplZ55GHTBJ7ZqL+H9JZf6S5Gipo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHANIOimZjCTiq76BFRcbPLsqb0kMj9SP/XF+sW6X1ztTkEAeia
	tgUkFvjNH7oEerMvuM0s5kxs3GvAeMwFkXyXGUJ/vHkQrJaTyq9HkmEj7lPJI7LZwA==
X-Gm-Gg: AZFdTZek3R0HYXi34b7FRvjeYCXAwE3ag54eXvAYOJxihzUTUljvqX4l+Z22L8hlIe7
	c0XinFLevQ10aWu9NDm6efRHr6bAJ/Hpft+tw0f67mZQ0biO9umHbx7cch1yMVxGkw9oTaGRh3g
	XX6Lrnx4k6zDLr6zwRp28u5mXws+nVXeIC4KHeo2j75sz6mhZLKAWBLs2qzRrrszPMdA9S4MoUu
	sw03fwTKQIr/0CDis+J0XgHRkvfveDIqvf/YpjjeDLKY2Mcm8qsWYGU8rMw/h+Ew7a5dqpWRbxS
	b8kHJzBw5e2OCnjSyfQuPRxpX3eIKbWabFemrUzV+zrE2l2tjHHdLuRX2ZSf4ROCVhOHKHrFq0E
	/zmDzfx0Pav/7hLYmBKqCw09J4JKanS87czWqO+Qn0uwpyU+SsE6uOOFspdD8AtBw82EQwLsOF9
	bfaSxciERemDHHGPvKRdsZW2g4egOeFqHgKpJ9dlKc0dQIqQmqAdb581LGTwSvAIwotVNDW6kkI
	3bFAIcBDFyYyd4dLkWNK3FiQlBMWjMXxK6bUh8URjmTItZAit2Sm/YKbrGCTVBSiKz/MXDIlnwa
	vJxmzlkegXXMvugHtgBp5Rup2SU8yxADY1JwcYDsOTEcuGZfu0vF2mUFHVdD51kMAKyemVIs0oj
	2kiOgnFq4RwUjDPGa72Zlxd1/ekrFYVMNwXkcHnSeDCVi0yu8F3D7wh9osTNaTpt/vOotbe/q73
	ARlpKf1Q8IKqPLMBnLk/FfBcDJxq5Iury0Of9JxS3tp3fKBZbbmKC4vGVobedAUr31/hSJlZ9dF
	8lDzKxpkUy39MA+uThIfKb+Q7KK8dS1hqvhJbJYVGX1mSQi6A7YS/AOsOJ5mf6wHsp4sw1RmOXf
	pwTPxNowXMaHt/b36suYOJVxyqQYUQL4OgK4uXmhxNE+S+YcKXm/E6ehb4raJzjncPhiU082Dzw
	=
X-Received: by 2002:a17:906:9fc7:b0:c52:5860:b90a with SMTP id a640c23a62f3a-c59ea94ba16mr1004362466b.49.1798317532775;
        Sat, 26 Dec 2026 12:38:52 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca777sm632708966b.17.2026.12.26.12.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:38:52 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 00/11] wifi: ath11k, ath12k: monitor mode fixes and filter flags
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:38:51 +0100
Message-ID: <20261224-08-1252275-julius@bairaktaris.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

On Wed, 23 Dec 2026 13:21:15 +0100, Julius Bairaktaris wrote:
> 1/11 to 8/11 are fixes.

I withdraw this series. Too many of my patches are pending, and this one
can wait.

Julius
