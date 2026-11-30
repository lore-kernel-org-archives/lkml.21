Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028674;
	b=14FrTCyTKv2Db4sXhJ9cmJYzAZmkrgpcdpPiuIdtfuewXqxjO3zUT0bEdNE/9ioQ4Yl1
	 LxX/S2mWqHJ6nhyV+ltXXdoEgCb3UfMJ/ddtiKHWlvPJf1qbyichqeYHMIKg7Ctc+/BoJ
	 3mrxZSVB0DXJNpuK4qukvWuupJEP13QFbJPMLu4Q09iVEEpQacOhjsggEVDaP/s3uRXws
	 JPGT2fFdExNqR3ZxRX8P3f1ZFZn2qMWy8pgCQsJXdtcqQeaM6RihYA9cPnO1XBmiFVo3F
	 WWXBWExlZsuaEPjUX3Oa1/MxERw2gn3uWVNuI5V0707aVhCVQXyTO0r2mV/fdyJx/oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L2MXZRGSXMcxPplx57iuzh2XgbKwMLoVpRSaWcT/AbQ=;
	b=b/nOvdbqNKcRW8HKamt38bHI4pnWJgz0ZhLGKCiGB8aP1e8WYN6TRK7nL1oO6HZ3OBhP
	 xoKQIDgKlScKkIpXjcT1bXWjcuaz5N0L6FepcfHSkZcgmhTF7ZtugfjOv+XVcMY4RCisx
	 SUAaLE4nr5jxixomCAZOfgAUhxzSlXyclDN5yQ/uoXuVeMMr30eCpXmv/ltdg9non7ECB
	 NBLdPAaEy0AIpMV712FSheYuxAM+yOdT9mCJbDgKeMJF5lPDPCbsgnMhyOLZFSxXVNkHj
	 tgZHZHpDFieylM1MWSbP2IPgam2aF4hA8z9RfKzhdsuWK9t2/Gr7BSZ7kDNZlzGFTVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M4skCcGH;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C75C5606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C75C5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M4skCcGH
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5786e099cso9706110c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028673; x=1796633473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L2MXZRGSXMcxPplx57iuzh2XgbKwMLoVpRSaWcT/AbQ=;
        b=M4skCcGHHdainF7PbVJhjZs3yXldPTDSVvi4IPEkZlbWNnNQhjZFJVQCtdK8b0WS9f
         fJ+5+Cs7E50DsnqiwngOrCIIv/ywyrd6lPc8FpPQypq73vB4KruQkCA7psBzQMmdNvhk
         qeG2cjZtHXLbLFdcN9E1ojGgFDRg+AxOpFHBeBnqbYmBA4vnMvQvRWY71m/K8tZnE9kV
         a1CVUxCnNG318yAnYZWZr8vpVPsm69WfR4KU55BCViy/8B/U/5Qu7al68orYiFb5GDau
         /7F1L+LE7n2qPZv++kKpreulM6PkUpG2mVrTHCLvrFK/G1avgLiju5S2rDvQB9UxAEB9
         uxig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028673; x=1796633473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L2MXZRGSXMcxPplx57iuzh2XgbKwMLoVpRSaWcT/AbQ=;
        b=25VCjx9ZlMzNRk5YKaHKPLWFwQ3hMddB+E+zuOh/6JDZPAQp77NehaJTU0vXctHiln
         pxNyu+qCAcOKPVK5DW64G/v22VCaTl8VljPZIGN6UT8vJNXYVkcEP0rQ2zadiZQ8etwJ
         PpR59oP4mcsKIsUU7NI7+cpiuygprM2bUrQ48zkx+Xm8W5PC6aZg7bxW2p2Ic8TxwCk2
         8hRcApkWqX5C2cQMQKDYsq2oFapc7KUdhCfo6+WD6uOUhLYIQ+sfrMOcMqVA57STViZq
         VzE7pkUYExAwzOofXI2tWYojgXC5nQxfp59cteozUt+hF4KWJ9eHmjjaDJ3U5dtFwsGl
         n/yQ==
X-Forwarded-Encrypted: i=1; AL+hErGhbcj8RVdC2YyLOUpJyWBtzSd/6Yp7pX16N/3b1McIXEkgrTfYrqD0QbE3eejlyphUXAxhV9Wne2te9js=@vger.kernel.org
X-Gm-Message-State: APuU4Z8O40qEJ8JfiSa9XChWls5VQj3dBxNCiQWnAR/1KITa1WX+wHGv
	+1QJ/qjjySyQd6G4M6LQ94LyH8YCghB/vzCrT8SLmkjRnlpzzbW8SYc2AUn+Q0o=
X-Gm-Gg: AZFdTZe2rBrPFUs1dEGoj9oR/WVZbCP+nSpaSJc2IPIgyo/FtpWMx46DKUUo045HDjd
	840v1NGhTo0mTecO2IXW3MQX4sBA7posiq16IHMhN4yIUEySSU02TskukfLU3j195pop8yr/jcE
	rHcvhHulsjOPRKaGMTlOUUl8lWeAverNqFe9vZtYhOSrWa7X0tHLB53FiWxbVZiPyZNjl4q8QV+
	/l4uaHQHT0qxV88TvdmPBDhm9hwUY0L3PStjp8scJ7ahlxC3LCjBxI9IXfu1aXTztPYXDOZIHJW
	CxLUgTodkWxq/ChBTZ+o3eXOxihNgXNzllAIdHBlUXID1eDhiHXvdmXxgcDjfpcpuJJNubvGA1H
	B0KdYq8i7URPgv/4Cj4lL6nRFiV9lfYoYQtVBJjlW3qAF0ugLN1IyL/2yopQRk4M4LfMwiaPAyu
	ewWfC77G6HKn7KAQVupSS4HdlhzWmq0ggrqKos7S+CylozWFp7yXFDm8YA4qwJiEu3f8/WGvL3P
	4REjXNCD1JsmqNSyv9tupxBVFcXXI3IaK05mTFl+Oqd/MeTKZhyr6Pim3ml8+J7N1DpwuJayJQe
	vfOdFCFZh+qqdzgYY5cG/ILerTmzRcpxFpoHj1T5A8zt/6CaTAdcrqVlrwQq1yVYoUE1jqiGL/1
	xD4/x2jUoNw==
X-Received: by 2002:a05:7300:c00e:20b0:386:c3ab:ab7d with SMTP id 5a478bee46e88-386c3abaf3dmr4503551eec.3.1796028672778;
        Mon, 30 Nov 2026 00:51:12 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.64.11])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm122418163eec.11.2026.11.30.00.51.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:51:12 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: atharvatiwarilinuxdev@gmail.com
Cc: airlied@gmail.com,
	alexander.deucher@amd.com,
	amd-gfx@lists.freedesktop.org,
	christian.koenig@amd.com,
	dev@deq.rocks,
	diainquiries@protonmail.com,
	dri-devel@lists.freedesktop.org,
	ed@aicharmers.com,
	harry.wentland@amd.com,
	linux-kernel@vger.kernel.org,
	simona@ffwll.ch,
	siqueira@igalia.com,
	sunpeng.li@amd.com
Subject: Re: [PATCH v3] drm/amd/amdgpu: Add 5K Support for iMac20,1 and iMac20,2
Date: Mon, 30 Nov 2026 03:51:02 -0500
Message-ID: <20261130085102.1205-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261123102740.1389-1-atharvatiwarilinuxdev@gmail.com>
References: <20261123102740.1389-1-atharvatiwarilinuxdev@gmail.com>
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

Hi,

Can I get an update on this, please?

Thanks,
Atharva
