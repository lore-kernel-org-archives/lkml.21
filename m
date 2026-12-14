Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214227;
	b=Ov90b7NCMtM08NZ7RgXiS6vZP6dwS5vpHN2vBZT5PLhiEV6JiuvvHfAAIfkC3WYQmne1
	 I1VoV1aqGkuZ+OoTpMYuH4vsaYTQmlUU0WNUzMygzowy8nPzzsNoedltZsf8X8aiJp+PL
	 zy6UEzxYYkB8aVm13kP0U8Mw2f1/21ktMLN397HlZJl6JgpSmTVrcd5RUHVvyp9/ZaMl+
	 QxUj0f4NxKyprhbPlzmO6T2jEcaRSIdzJU9ejBO8ypJjifJuJ4ekoLhvwIIhOihmRzoR4
	 +Gy/H50ptgzVfBnkRGWdpdrlA0Uw85l1qDdBS6wCw2hk51rEZyQxNGusgL7SZuzIjmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zPn54BCa2jwTD3tu2GE9CULkVJHaQk4aA8GvWGgBwNA=;
	b=l9Bu2xXSSlDom2dOmDqz7amh2wtaP1SefnU2Y9NJGWuUAXbZ8KwcGYQpUPh507xzwvCd
	 F/2U7EkSRb61YY6cjrromCIQvt65M8Pc0Z0KsIHRQ9FdW7cnLrorIm+Ck+aRDq2EvaEmd
	 NnZDOYgxap4KkmtsiDIPB5dKbln9kfMNtspiu/1SADKwmMXhDhzcHes7XjxHXNJYBeo47
	 3hiQXI3tRmRvbWbPPKGhMHZsYF9Avs+Rn1eHGKBvc2bO1MhUut4YwZbvydB+fAwD6Nd1r
	 bnPWXlBF44bUA27yOdIM1q6UdGLf7e6zvHWJcX/0015ex5TJWEoOVze5H3ssW/p8IOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=glO8f5zN;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F38DE606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F38DE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=glO8f5zN
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-57ed36fe639so1430839b6e.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:10:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214226; x=1797819026; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zPn54BCa2jwTD3tu2GE9CULkVJHaQk4aA8GvWGgBwNA=;
        b=glO8f5zN8mbxoc2xQFN+6GOjlddLRcpZ3PvK69pdJHmn3gTcxBDJvdQpZN00TQUxSG
         YSHKwy2R+A5H6fchUPZ7rfu55SRL9i2nGxQTSw5Xn3IOPLh4Enz/2ZbtGi12BAcRbjV0
         iujw5D+0JaBhfojj4mq5Ru/0yO9rONvthAcp2ZVdaoh9ngPZnaitRDOhRx9CSZ4xhFED
         3jmPmYtsF4pkdEVDnYX6Rh868vT0sZS/ygW/d9X7q1/S8OcaPDv8S4PXYTGqJhk5Wj83
         PsuKI1KvDmpCNr+ZGArLWZa5AnJrIUq+PmHBlPfBrR16i4tbfJOPbniNg1rjTM7sId58
         r+Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214226; x=1797819026;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPn54BCa2jwTD3tu2GE9CULkVJHaQk4aA8GvWGgBwNA=;
        b=CSlcdxEOrmafTGRoi03AErP/yaqkGhP/6rSXOaOmBlFSti15Lt9vX4UenCW4lwy2zf
         2BOfZNTgPtE/aAjmp2kqR+hkOoojGYwRCFSPyQ4PGBrbX134MguXf9I9AJYQNyfYBAZj
         VRBAKkqEDk3s0/WzapL1aiwatqNRbTJpPNXHXwCpgGcVoLaP7b/OB2taB/CTJIaoybwh
         cLxWxP859W01Thi6LpTGW2VYVhhGuaHbDZM1y92DPZl7wpraOEUs7u30OjzOTDwZlFb/
         dJE75GKZ1tD6YPA4xxd8K608aMjoPO0QkoqaTjjia7s5xWiPRb3p3s3TWOJAWpsmAEWn
         ArvA==
X-Forwarded-Encrypted: i=1; AL+hErGwOAZQ/aCuqhQralACXFcO53wPayrCRgzJuAV3XgHj5QfbvGzqVIXyvx4/0vpa6nlyew/Wf4dP+PatFd8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+oRFlBJ4yz87Fz76yVvwDtCrsk16cM/8u+izouT5YwakOglG5d
	3zVrxBcOwnFCRcYT92qRSZW1fz0QzPGKPuKR6oMUyYSgBcJWUyeTFUmj
X-Gm-Gg: AZFdTZc4mGGTT2y9AOWeSTO/oL+L4QD++adNhowp1ySnYvluzr+f4QcLOmHFbrajuxf
	lHNxOdrZ3m7NUENInsmOsuqhxCy/TiKwi7k7P6XxGzwj2XpKC+uXa1VZeSvHlR1MFC+zB7xWVow
	IpxQ40AQNnWhBcXFIzj060LwiqZiSfN/A0PHKb2crrxjpWZ7rFMbM8Q2pzyZLc+mB5QIxQfOFNo
	EmqQNH1n8YI032i5DlbOKNCXRhRL7HNRN9ALYOAeTHLi6ya2aJpwBgi+wYeIeWMmcXlUtocGEwh
	Kj8qi6CTI/Tlq3ejT1WgGL5uz2RluDGhJ8+2WL2f6eARv3pAN9sjgKQ+N06Kc/H5qSkEQqG3Vd8
	xbvQWF2uHRheMcS2ve8sWqMxDN4OGAxHYz8t+pcl/Ilq72bl914KdLCISeNjkVr8SFMKpLAsyUl
	17KEzMV1to0DjtvO2DDeDs2Ash7aq7TK7fxYnsMU1cDixOvh5xon/hx5SIn9dNmjrY6Gmoe/4F0
	jZgngUzwwP3eLRr1HXzSBG24mb7m1THHTZdEPgnmRfHxvmf5RjsCX8mj/+EBv4nxTdSOqE//gOB
	HEyRv7E7F6iyh0asSA8fiz5XOleHOi0omUlZ8F22STKyRsx9Mi4wAGez90SL3xA26Y9asxT5DXz
	M6eCMRXEhEp/zl+eISv5wtyIg3OTlHQ==
X-Received: by 2002:a05:6808:1c09:b0:567:c9d6:b2b2 with SMTP id 5614622812f47-57fe9b828c7mr6150682b6e.47.1797214226075;
        Sun, 13 Dec 2026 18:10:26 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7137f67sm5214902b6e.9.2026.12.13.18.10.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:25 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
Cc: michal.simek@amd.com,
	tanmay.shah@amd.com,
	saeed.nowshadi@amd.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	ssengar@linux.microsoft.com,
	tgopinath@linux.microsoft.com,
	srivatsa@csail.mit.edu,
	jay.buddhabhatti@amd.com,
	gregkh@linuxfoundation.org,
	radheys@amd.com
Subject: Re: [PATCH v3 0/5] Fix CPU hotplug and SGI cleanup in Xilinx drivers
Date: Sun, 13 Dec 2026 21:10:23 -0500
Message-ID: <20261214021023.2367586-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204050453.18005-1-ptsm@linux.microsoft.com>
References: <20261204050453.18005-1-ptsm@linux.microsoft.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to for-next branch, thanks.

[1/5] mailbox: zynqmp-ipi: Fix CPU hotplug state cleanup
      commit: 792c7fb778e3
[2/5] mailbox: zynqmp-ipi: Fix SGI cleanup on request_percpu_irq() failure
      commit: 788d57e5513c
[3/5] mailbox: zynqmp-ipi: Remove redundant percpu IRQ disable
      commit: 3e49ea2241cf

Best regards,
Jassi
