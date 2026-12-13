Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797166049;
	b=DQIlCzxwXZJZnDgA1sXQCxYKdT8nY3gvdNRpgRnF4zi6m0ayByn1Rq6Gjjlc14XMRomz
	 xeGaqZLBLGoeFidkQYiaindKJEYNk9twnzVlvvJUEbWTFGvjVGO8KLVSJsd1brC9bwebJ
	 4eaTnrQf/3O2FpPL3b+axczwN/wXoImCr+bbz/CLQgVxoRwlpuJe5mvyJ4mkQuo5/fH/6
	 bMsvGwHGx7JuVDoFSDO/uqweWsSyXF32HuPjuBcuArsRyGHWflN4SOJ+3VkT5F713vhOL
	 4ieGUyYKDr6yEg99tdoawimRW0YzR7SpUJzQI5MvFJ1f+VzDAHTQkrIDhoL8oYx8v4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=a3kiPdEIuyV9OeOh9jKuCIk5hSsulZtffyyPn7h/NYY=;
	b=luUNI7o3iNGEmJ+qY5k6lGCiMIqcua/R+3K/uG6TZqVJeXdquD8tgVqRsDZjRWdLa9WX
	 BbtMlOUVnseRFNyEDsiC7xAZbbu5AokHPZO7AK5+Ec28kabdgn7u0UomNCfuy4hy6Mtal
	 vsCl72J5p0QrYTmrnGxUXwe1D4bFG6ywtt/9v4QZnrjZhOyndETetqohwkj0psvdKwbsn
	 QAtnM64wTFTiFVTOy3du1HC6ACYuS0q20pxuPgNnkm3EwZj1C/35PFlQ8L2+ZdrFfNGAT
	 fzxuUiDfIeiiXBBdHzFSpfak0c5Y03saiPGqzdMYI54OmvSyX0CgYRUjagZSqM5P+qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FtwVacdL;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9AE3606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9AE3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FtwVacdL
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38747f42472so3743768eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:47:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797166048; x=1797770848; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a3kiPdEIuyV9OeOh9jKuCIk5hSsulZtffyyPn7h/NYY=;
        b=FtwVacdLBvi9E0pOSGZxGrPXI8wBQKq4xgKaOFUcrcMgJLaB15E546kDRz4w+uxbUT
         J2YqSQ/qPX6jYEbDPuvHWexODCJSx1y8Y1dD4zkkLZv4FBFg4TAusGfwzxwlHxKX3HiG
         pAcwfeeWtybBL5lVwXfEl8rylyZHDcGk5vJxDuzBrqjVwD5NIA54pRyUq+jH73yRdU1K
         oZoyLNHEtVNN3oin7xOalmZ3Y/6XE63FMbaKR++HFgxd8GigPvk+qceYYoov19sucopH
         RIrvP4cHwQLohOE0YaAEld2TN5JcobboydYxWrajgoqKl6vofp4CM6Xi4sgwH99aA8FQ
         SlwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166048; x=1797770848;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a3kiPdEIuyV9OeOh9jKuCIk5hSsulZtffyyPn7h/NYY=;
        b=P6oH+NaM5rG98bKgdX5KvYYmpZ8soea0rQsawf55dJfm9NB0sPtDRqpz0yB0UBQB03
         JgBq4+CioXSfnJO3R/cXjt/NsL2aqMUwbFw224dpJzsjH5at9L8WkS/IDYYCsRfe4LQt
         edq4CAgXw9cFOrslvhoPLLVUqNajXOIxzAaQun66gUcu8A/MW/rdqQydM4uaZXD6hJt5
         DjU0x83WLLTAJeeNAUSO6tCuwzG9sFI9x04Slc3lA7gScDJZ3REbAirf7WRRD2uu2b+v
         ppuHtt3sp25mzE0hTbxe8tVrVY7EiCEI4w7s4RkCPtX5R3BaympNR0qjeZlZbFkr1dmB
         QikA==
X-Forwarded-Encrypted: i=1; AL+hErEdaukRtd3Apr9TjYLwHLtMv4dRRjtBPfTLqZHCCT9r8nUAejo6uc3pU0WBbVIf8MHWt2Lj5QaZg4gzwEE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGNYaP+TtjOsU8FJNqOxfHU02mRqQtHW5t7eUG+3JdAjE80VaP
	IAUAs6ujz4DJWaFk5UdgxAFM8UWNt6V/zGsa+ODKbJdCLZmJWKvkI2q4
X-Gm-Gg: AZFdTZd205yEuWwGwi1qFOGd2DXpwmmdk7r+bW3pL65chGISw4NDr3jvnT+B7KtUePE
	ZANyUNGUe0XCt/zrZhoGK9i+a9/kBRZJao9FX6q7DYrdVrzDQdSPyPJGczKc1rMZg7bxHLfNP26
	v9cGf2RO1+NyV5Gj+0jS5EVitGVFwnqM7d3F6WXqDlVHw7fdzUeMelr19GXIppM/H7oLM6HAnfV
	O7+o61nZHD4uXy2MVeif4hOOyu7+F6JSkhwcGeIKEIR5oh/wJ5FgJIH29U2iulREY9RJTPFTnxs
	GbhOLKgfH2Y3MGWpOXJYYI+PtanwntTorKRtxZFnrUo7tYWYRLCh6ZZt5tCvmB62pPG9VZ9oo/W
	EIHmt4YSEWANeXT1mtD1+h0qRV/8K5cTU4q100cqNGEAa1n8HisNYi0sR/8AS4s8/igp7KMeve+
	PJYQErU5FPM40McOPM+5b89l71yN1FKrRbzzmaVx6cmfLsK6eiLw1OPxkf5cC4H1JoSklbrdOrf
	gjxW0hK8M9IfTJUUv+jSti2j2bg6B0YAPqrcpptgRLcQbvI4S+QP+GCSfNSS+J0JkI6rZ2b4GCP
	4BpGAIR7rmem7qt+xn2mLvAtAs1ak0z9js0AOERVoQI2Y5KkfKt7PxhgHMzdHq3mWv/Mkr57GJB
	oLSCjFG6wW4Li6bYVHel8+ed2WntN1yvhkxZp
X-Received: by 2002:a05:7300:7313:b0:367:185e:867a with SMTP id 5a478bee46e88-389fc9a0d99mr4763651eec.38.1797166047758;
        Sun, 13 Dec 2026 04:47:27 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62f33632fsm5585036c88.4.2026.12.13.04.47.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:47:27 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Pengyu Luo <mitltlatltl@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Hans de Goede <hansg@kernel.org>,
 Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v5 1/3] usb: typec: ucsi: gaokun: Return connector numbers from refresh
Date: Sun, 13 Dec 2026 21:47:00 +0900
Message-ID: <179716602066.49732.534304374389854273@gmail.com>
In-Reply-To: <179708174099.96393.9216386841992281434.b4-review@b4>
References: <20261205002923.1370-1-getfeus@gmail.com> <20261205002923.1370-2-getfeus@gmail.com>
 <179708174099.96393.9216386841992281434.b4-review@b4>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Pengyu,

I agree. port_num makes it clear that this is the one-based connector
number. I'll use port_idx for the zero-based array index.

Greg picked up v5 in usb-testing on December 11 and it's now in
usb-next. Would a small follow-up on top of usb-next covering the
naming here and in 2/3, along with the fallback comment you suggested
in 3/3, work for you?

Thanks for reviewing the series.

Best regards,
Lee Youngjoon
