Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629455;
	b=TndeaA6hFQcPWRKn84ob12tZjFAPwbmM19yf1WHEI83tZDLfuASOtP7Qo3UpeVG4Inpr
	 bYocYKGB6ATYNel1sfoSTosj85MnClxcJK3BG/cbBlvHsoXGnr4c9JvkCFZyJqKRzqn60
	 NDHAS9NsVKOvrevCDkRe+89rG8NXmq0y+bP5+k5SIUTo4Xg+GvOjm4BuCKf6viAEeHXW6
	 3uLL1oMa1gIJTOog5HEdUUiiVjLDb+s1vNXO1x/rPG0vQHjNnAKx940BPdG2e9RpxnNKl
	 uZL6wtEnV4jLOxNuXJp7TM1YvX+9Mh+Z55kUWC7P8DuXC2maOWCpa+am32oTN6FQu3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hddAGFKwGA0Sy/t17ischmS5FfT4NVWYr6EgM9QJe0U=;
	b=QPoSspozW+7AkhtWUSthBSP5bG3eha1PMgN02nFXLMJTPWL+P+Scv9QF/+KzL3N62gbg
	 Jr/vLaxwIuRWeVKUrXOBJ5Cmb0VrdiLjG+dloPq0stzZ/SrTAawOaz7FewJTme/USTGcH
	 reJPliLj/i5UMreEW5mp2YHwcXG6heGFXp6l07He2q9N30XwHFbHTwpBv885CJqUK7PBy
	 YI+CGLr0MN2z+bb8iY+D0RnIMEERNS9cGGYtzfbsSXrra2c3K+/f/kCZYOzf6EaPd7XYN
	 cxST9fvYP6qQh31Fu1hsBk2ViDlKo6uPaizk3ZWoAbbXNsAJISB/5SXQ1cJWlYgBK/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OsIWMAs7;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8550606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8550606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OsIWMAs7
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb66245c51so1402625e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:44:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796629453; x=1797234253; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hddAGFKwGA0Sy/t17ischmS5FfT4NVWYr6EgM9QJe0U=;
        b=OsIWMAs73dStb8GvR8MabRSlx9JXVhjSv/ZULUIKDMiEruth46fnhO29u+1m1HU4Nr
         4Mjm17WoSR6dso+H+/RtTC72fS9/Mzpv/43uor0iHDKT2MlGLtMH2PDlJaDg6kcDoGl3
         BF1Yez8uADpZlsqc4FA77m2Hx0kQEZ1RcuMycMJEnFVIChpJbqD08tKeh5DZ37J9nIE/
         Tv0OK4LLcU+4vXB6/XIdYYsdF3N5sjrzLjCqAXgMIF4M3/V2UiMYzxky8JyoPGa/CSyC
         fPAQtHTj6Efh7kz0QRTO9nFRbcCmx2/NW8SHSihZ4f3po6AmfikdZuQIujMHMD6E/ty1
         VqAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796629453; x=1797234253;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hddAGFKwGA0Sy/t17ischmS5FfT4NVWYr6EgM9QJe0U=;
        b=QpdzEX1kC7jx5Kiuafguyt4PrUGsSlwDNa9H39/IuLIBI0+f1bRpdUp2619PDM3ZeD
         Syk04Qt0UtOQJPqHPBUxfJoN/uhPmL43r93MYJosCvTcsZaOHM6v5/oOb+qGpM2GUvQT
         q56VaTzjcviexfD57HXigyIc6hqYIzO9EJdvv7AQNnoTk2DOyh6y51NZYKZplZXEGCHx
         eRpRS12xXIECt12qTFltKFePmqozYLo4dmjh20vbUApNmzjxEs44sNxAFg53AkT4wRA9
         0UjGsYX33DBQ6TafaPW58yFRRlrYkIH2wLDQGGSkVT+ZfKuarmyiQL6VtHgkfSNMGULQ
         FVYw==
X-Forwarded-Encrypted: i=1; AL+hErGZsXYxKHeDkeD8dpYgEFDXPTuT6hkJgUddxe86nTzFHMCGpnQj1qfkHhvkcQSb0b5iSAVepWLQQZ8E3xQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ERHmgMNmO/yYvfQCVRgKPytrVH0D1mCy69kVt5uHNZ1btjkFJ
	sVrcyPDmdQ4YgBOPkYXhDK2cMo9Ax8QAjvLcqDLqTUKGEQTDemzV6EI5
X-Gm-Gg: AZFdTZe5XbrUCli3KhvDCGwl+oqiYkCq17R1lUvbYWen6VuUYXFP1hPAnIRvQcqjDWu
	bF1I7I9Vq0ldlDb04PbuzqUh4rRm8Gx18Irwh7kVqwAqZkSd2uKFeet1hHmkZpWmi/n4lCGqINJ
	3UhhLWr0k+R4g9n/Ik4lFB1UV26WEqg13/1iohQRvkGpvtd/m4dhjiXw9Tc5udqjHvQWvz4HxaL
	l+e+y+QG66aNti9DxN/su8Daw6MtpzVvHW7dZISYW4SIMpE4RWMv0PQE5ITWXX3jYLfuYPC9mZY
	AHdJQwhoD9tWr3Sje38reMd2tSbQlL54QLAQJ22THLDuYV6Mr185mMLeh1oNJXDz+puNe55B+DY
	quTB/TVAOo/BpmDG6/rghOHf4+Yz6f9b5FijAynhvKk1NOZVipHSlE5Enr4plDHcJc8kX9IQbP7
	8l+BKFl6AXi+/yss3ytO09vqYGEWEMRmWt365wtFoKqjn8M1dAYuKp4YLmyc8qT8fFThy9Zvxbi
	Zw7jRZ2vezQmo2Uddmc3PoobM+oOLvWNaTTI6cNORVOEmDROm1ezMb3vgqzS9woNLHjHGpu8akx
	BZTSLRFWOjGptmkuTZDTWpcveo+TXBXxC8u/fF5UCZk0jNSVO4WOKy2/aeWjSnl89XgBlV47P6H
	7PDfJ/zTB0xl+JZx9bTA=
X-Received: by 2002:a05:600c:502a:b0:4bb:bec2:33ee with SMTP id 5b1f17b1804b1-4bbf109d05amr148547715e9.1.1796629453290;
        Sun, 06 Dec 2026 23:44:13 -0800 (PST)
Received: from localhost.localdomain ([193.255.169.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm22969014f8f.59.2026.12.06.23.44.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 23:44:13 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Simon Horman <horms@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Kyle Pepper <cochcoder@proton.me>,
	Jakub Kicinski <kuba@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] nfc: nfcmrvl: free skb of deferred TX URBs
Date: Mon,  7 Dec 2026 10:44:09 +0300
Message-ID: <20261207074411.67912-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201072922.16127-1-ahmetbilalyazicioglu@gmail.com>
References: <20261201072922.16127-1-ahmetbilalyazicioglu@gmail.com>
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

On Tue, Dec 01, 2026 at 10:29:22AM +0300, Bilal Yazıcıoğlu wrote:
> 		err = usb_submit_urb(urb, GFP_ATOMIC);
> 		if (err) {
> 			kfree(urb->setup_packet);
> +			kfree_skb(urb->context);

The Sashiko review [1] points out that this kfree_skb(), and the ones
in nfcmrvl_free_deferred() reached from here, can run with interrupts
disabled: nfcmrvl_resume() calls nfcmrvl_play_deferred() under
spin_lock_irq(&drv_data->txlock).

Thats correct, and this patch introduces it. It is probably harmless
today, as nci_send_frame() orphans the skb before ->send(), but I will
use dev_kfree_skb_any() in both places in v2.

pw-bot: cr

[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261201072922.16127-1-ahmetbilalyazicioglu%40gmail.com

Thanks,
Bilal
