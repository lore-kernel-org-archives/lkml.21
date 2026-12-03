Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270076;
	b=B9uFTec76aG6APcrawW6I37LriZ84pbdYfkh9skZ6Kupep/GOFfeBsoxZaZZaB977HhZ
	 VhKM/YsbWH4TnnQjkVQgo0ZWxxsC5BAGqpQ/SdL7iZaQJ8rpAgrVfl4MHjA8wStCSc/iW
	 Gfpdr1nov1iEwVm75EG4uziNMVLK3THc7aOy4kmzZKNenn7FKwRS6kw6kt9fz0qKn+oGD
	 jI5QohfJd3lAyPfubfhhDrtOBJC/yB3q4X3vULjt4mUu5NtkVSQ9KomT8iTdy2N1d29nE
	 LDaje42nZ4gLsUDEwQwHPZuURFocuwEVgONj82bGm2u8WCZM1v3bD3dDOKXLuS1IfnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270076;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=BQw5mDz8rlD0yYQ/AKB5dty+bq1MLR2LOEbrkFcJjWQ=;
	b=cgP3RlZK41FbbFpOP0qiAUbi2wlXnNWI5ckU6VTFT/dgeT2ewo3151AYUrvM30jLegDm
	 YsHZWVoPjvYdU8PwpW/LJkPXlhHvWZ+QtLj6Zy30WM9nFs1Q6xMRJSuM91B4oBnQtnMk8
	 OyWjPqU3SxAY7jx2zuDi/9YWX6Kcqx2gOlIBFHDZvVePwwusLCv2Y/xUIBZ+eC5o686xL
	 Y4w0zhcPC5G/hwegomXdW9gWV5WXIRhteoEZWB+sxZl5EmLaZtVwOm0sJZYZRMT2s7KX6
	 KtPDxt0rMxc6lZhkuK+IvRu7MgdnX0A7XWU2vIDNFr+u5LAwDA0zK77qmPfBx6x0P7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD49606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABD49606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAC3wJH45xBretdFAg--.1964S2;
	Thu, 03 Dec 2026 11:54:32 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Lee Jones <lee@kernel.org>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	patches@opensource.cirrus.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mfd: wm8350: return an error for AUXADC timeouts
Date: Thu,  3 Dec 2026 11:54:30 +0800
Message-ID: <20261203035430.67459-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20260702160019.GZ2108533@google.com>
References: <20260624144227.75230-1-pengpeng@iscas.ac.cn> <20260702160019.GZ2108533@google.com>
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
X-CM-TRANSID:rQCowAC3wJH45xBretdFAg--.1964S2
X-Coremail-Antispam: 1UD129KBjvdXoW7Xr4DWrWkJw1kJFy5uF1rJFb_yoWxCrc_uw
	1aq3WrJw1DArySva1DGF1jyrW8tasruryYqw10qry2ya48ZFW8X3yDZrn3Z348W3s7Kr12
	kFn5urW7try3WjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbzkFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2IYs7xG
	6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8w
	A2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr0_
	Gr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gc
	CE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E
	2Ix0cI8IcVAFwI0_Jw0_WrylYx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJV
	W8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v4I1l42xK82IYc2Ij64vI
	r41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8Gjc
	xK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0
	cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42IY6xAIw2
	0EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x02
	67AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x0JUsiSdUUUUU=
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Lee,

I checked the callers. show_voltage() and the power-supply voltage
helpers scale the value returned by wm8350_read_auxadc() without first
checking for an error. Returning -ETIMEDOUT in the core alone would
turn that error into a voltage reading instead of propagating it.

There is a separate read-error issue: wm8350_reg_read() logs a failed
regmap_read() but doesn't return its error to the caller. In particular
the AUXADC power-down read/modify/write can't tell if it has a valid
register value. My timeout patch doesn't fix that.

Please drop this version. A change to the ADC return contract has to
include its consumers.

Thanks,
Pengpeng

