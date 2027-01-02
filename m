Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798883665;
	b=FaeJ9r24teaYc+5BKPnWcx7ClBFgk+EY8J9R4AKbmbU9OnD5GSTNf59Zl6UwYBHr9Qmt
	 gnmr4H5e82bd9mNk3inTYlRM+cw1sG5CCN4l+54CPuCxwce9hRTmh4iwa0VQ0V4d0AtUd
	 p6TZPlZvbY6uRUwhlNOKa/Z+9+nsEVThJAAfcdafBqOum83db6LbEpsMtih6ftcMJONGj
	 bjfVq2bkcQe0gXS2fiGLdOg19wdFhu3BX4Ji2R101LnaOMyskywDJi4FwSW1lTu1lL7n+
	 q/uHSz/DWw/ydz/TNzXJkgSVWzSt7tOannFFSF2wH/FYoya6d6GAp2D9P5gOtH7hLQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C8IFGDgRr6DH2kVC8ZXV6577+pAQUFpK8ItfwzS9QnE=;
	b=5UaGXC8fxqRFCR1vPO80gRnkeK0MwbMFQgkEoVJ5wbY/8iuGwtjZHQI49FTJV4UGQ1mv
	 xusVllNv7lYl/NRDAKL/Yl8Rm6y9hUGHkDmYHV6wu3ISdZk3LW50+/zL/vz10UbU2tzae
	 DJ0Ld+hAGyTqV1mtMXMYlCpb+er2hfLVwlUlYevVHSMfE56d+kXLfed0P16Xk62fitUMF
	 X0rTkvUBMjpoiJVvZp7HXHACUiAsh/oZ/QTvuDWSiElZfDifcqEW5uJJlw0/NBu+2uLGh
	 dZv3YVOcYPoMS7MNBWqLRoL/qW2P5LXgeggBJ13una/zo3heOrdsKcmQLRZhKfCTQAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MuNaFk4G;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01852606A684
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 09:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01852606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MuNaFk4G
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso65200325e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 01:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883663; x=1799488463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C8IFGDgRr6DH2kVC8ZXV6577+pAQUFpK8ItfwzS9QnE=;
        b=MuNaFk4GyZXq3xMIYUcyKrkSv3WjJx84FVxjPXy4C3jqNl1KEdIWSJAYP76k8Pof4+
         bAqSpfV6+EVhdPn8dxE+6pIymh0C7rCirvAkY7z+5qihai52UnLwiOipgwLyAdPxMo1X
         dwaBtfVW7hTncKVOOdsaRdANxs/q43c4csYUljVRVx7/0KGjHK3VShf8nMAO4Aa/WzzF
         B+SFC9vS/EANZKWFWEH+XsauNsFLgCjjZCzL7zL1wAhQFvXkJmGuPCQKapy79LtY8Cem
         alkkEw2Pr+cDTA3dOMxz+y0YNPUVk22xxTSzOmKlduHxy/G/cF2RyADFaWKZRxl/7q5O
         T+2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883663; x=1799488463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C8IFGDgRr6DH2kVC8ZXV6577+pAQUFpK8ItfwzS9QnE=;
        b=aw0bDBQeK93KLt0ciV7lYN5HuxU9U4YW55k/ulvDmMaotDL9qYmTsqqrA1Z5sJKcBc
         55pmLTfL/QY8p3B8KJesBBO9RQfuU8Ehse/Qg8Ut1pUEKfnjpwLH/Oq3LGh5+GnCzf/a
         pvU7MwVv+hVncceIADzLset23v73xXBE+tyJgIKePc5ecNZrn50RJcqLOK1TnOHps0rb
         pl5aX3B6qEsCoGv0HoZvpnhe/XPJBOQgqn0E/8T+n74YHtsb8351S5BbJPizd2SOyfAa
         bJCxfve6NlaRmpBZE+ujJTwa5Z4xVtuJOryYV/7rZrs9rD/IPn2eZIW9/1Zx/RQG81yX
         BqNg==
X-Forwarded-Encrypted: i=1; AL+hErGq6HqSmptFXqdyXp/vBZx3g78HhiQ1Hjdpu9KF2gYh27jBIjwkSsMTHVe+NJLACZRuMUIivhLqCfPBcHQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmRfg2YH5opL1Q+4nJPagwRPp0dU8vkwpPTTkmQ52+GOpFDjwS
	oGiix6MBx2g6QVNIdDJzvj+R+1jrJgF2NhPsjF+NwyW6h5LGPSO5dYWL
X-Gm-Gg: AZFdTZeqJrkdOOvYTCsXXKH2/5umLURqrdA/3wfHgpSnIK6oPH2ogyxR+fsgy+TUxL3
	sKdVjsl/Hr/z+zYqCmqawuZgQOZyYR7Ya2kBhzADoN2mvCi5j3rJx1ufOb2THfQfRT83TDLF2uh
	+A5Qt2S1uFWmyqJS285p1wdcH1/VLs9Qm6Sb5EL0X20ixCSuFU9LxGP/Xyh0CJn6es5V1vvj1jT
	WRtGrzz+fsBDl3H71WI4qUVybFu5IYLlVjH3OcBtXiXBEfRNY+ROcm1WqNm/gYwGm2gl3bgGrpg
	I+jBQfr9izyU1vAuSRsRWajfMzru0W5aF8mVQ0jVULHazD7enRH/1kXCFrpejP/rT5MPPLlfe7I
	ADj/J8MkXQfU8TAQf2YRegtJ8ex2t6kf1K/0wGMtVVUhU5my7wqp90PmDEmo/aEOvjYXjBofhtU
	kwJ2PPzfuWJiC4e6YbXCL7jVOVF6X6PJiDz5EI8rvYA6IgMCoEomlDXpP2P7sO2RwoNK7WrhrIB
	oBBYtnM9hIomw/5qdYO28CtIiJVlnan3QeQu1QIoJvpDZSeqRINxwSP0PsiVpDvV8oZrYc0t1OT
	2zSq0Cx/o3OQBz8bEs6tv0+psrpkh0oaj/cVKxvszeSVrSGqx5JREpdXyfj5vIf7ouuKLjqE0oQ
	UUKTSAw==
X-Received: by 2002:a05:600c:4f0e:b0:4bd:b4f1:45b4 with SMTP id 5b1f17b1804b1-4bdcf8a18cemr544626505e9.16.1798883663216;
        Sat, 02 Jan 2027 01:54:23 -0800 (PST)
Received: from SheldonCooper ([185.4.35.110])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm695225285e9.0.2027.01.02.01.54.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:54:22 -0800 (PST)
From: Victor Carreras <vicajilau@gmail.com>
To: rafael@kernel.org
Cc: hdegoede@redhat.com,
	bhelgaas@google.com,
	lukas@wunner.de,
	mika.westerberg@linux.intel.com,
	lenb@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] ACPI: x86: Disable wakeup on MSI MS-1592 and MS-1594 dGPU root port
Date: Sat,  2 Jan 2027 10:52:40 +0100
Message-ID: <20270102095240.11334-1-vicajilau@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261111063221.14478-1-vicajilau@gmail.com>
References: <20261024054711.21587-1-vicajilau@gmail.com> <20261111063221.14478-1-vicajilau@gmail.com>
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

Hi Rafael,

Gentle ping on v3. It addresses the Sashiko feedback on v2 by clearing
adev->wakeup.flags.valid from an early PCI fixup.

I retested it today on my MS-1594 without the SSDT workaround: with the
root port and the dGPU in D3cold, the touchpad keeps working.

It still applies cleanly on v7.4. Is there anything else you would like
me to change?

Thanks,
Victor
