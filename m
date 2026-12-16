Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386212;
	b=dlsdbDG9hhj15JPZZnoLa0W9ZQDw/MzLkV2cTVlONAEgQH72l0Ml5Vmh5SF08VRiYBhB
	 vrqDz3//pQpR0y+U9YK1cRfrbhCkhcoyNqaav1nc+1udZIqUHG13UrYWjO/SvubnolESU
	 b14YQ6/Ednych4h1WWryoSaR+hXK1ZBtCWpy8Q9NQYDF0vM8p5m38Qjuh8o7vG9Fp4/zn
	 MVQCauo8mLE0kf5bwZjp5aI65KA1CIS9vnD2+WvsZfbyfI3S9enYo5rItgg5Mj6C7EmdJ
	 AOn5jWxHFS6OL0JssZg79MOWBHO7MXQ+YHPHF9DJpo5lWOjqMb7ffVBLW7f2JAOzN5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HuBVaSyqkrT4rwKuEaNNEQ6J5W3SQfHyVI3/h7iYynE=;
	b=0PjGcSAlp+wGjB3vhSYt8GVgh7LMSudkWqVc5OLRUX4U4mpHPckZlbblvsOmTwV3x4zs
	 ESHw2MijOHG3GofXFI2DoAGSKxXghK5jnfNtlDIK9Wf8OgiDV+aPM7rNLTaAJDhzG2rIJ
	 BE5mqbkYjTL/H/pA8cqo3GTABwjKIawIo9s1G/GmpDepdrkLNjwogkWwLzV95ByFT4eWo
	 V10LKVHwIiLcoocTzxO4S4hUy0VKtN/P9Vv9Xxj9cpGG21lMQg34Zv+rYx/t3LVWtuEsZ
	 8xNk3dNdx97OXwUqgjWw3AB9Kp3AqpIkUCpA4as0Mxee0AuTKSs9cYJJigKNERWnrAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVgwP3uU;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 919B8606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 919B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVgwP3uU
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b413997581so807411a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:56:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797386212; x=1797991012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HuBVaSyqkrT4rwKuEaNNEQ6J5W3SQfHyVI3/h7iYynE=;
        b=nVgwP3uUXkx4zJEW9SzkohjJNNbXY91LH59TFjM7Kh+BlyGJ21S+5tKTb3Sfb6jVpz
         qbQVlARsGdzAIb0cjqIVLGVsgd2RycWewpIHpm4E0iuPC66G9d61FEHbVoQzQPhqhgSt
         VdKO51EiQXu/uU+CQDHia0kv/3ZC9RwnEZXRoukmH4p9FaDyzniUl6CZIMV0L6qIsI2D
         yDXdYKvSe95NWauPYRyFMMT0oc1HonNXd++pJf1GbgXkikIbP2bKqE7xapqhkWoXuVzz
         65wT8Lmw231hBpSM3Jvq5lKm8BTN1IUqi4Iqzz5cByrod/GFUFlHg3Co20p7AaiN5IJY
         ynEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386212; x=1797991012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HuBVaSyqkrT4rwKuEaNNEQ6J5W3SQfHyVI3/h7iYynE=;
        b=PP1DFCpYnjIb0gcA9J24qil34itZjV8PEV1KlWCXObqY1Ch8zItOAbESQPCD6jotN4
         tFcdlp3/aJLDZZmm0BBwFbWfJ5TeVFGPPbbrouO42uRTCfvAmQNC6WiTbOSHbCu/hZh7
         S4vkGgF4P6T+d3z6MPJpTMS8cdhPN9XuK6gSGzRtgyatH0/gzCxDUpAo2myrzUjieNjs
         2ssL7zLS/9e9983ATOGk3P0qqCKaOPk2NbuM+CKQ+bMCWAAmZO7IMqxyvd8ZBf/b7fG2
         0oENMrQdH8YkD0IxgV2V++4pquBgRqkR7s8JHvYPVNJrcR/aH4czFZUGGb8zoectTpHU
         MNtg==
X-Forwarded-Encrypted: i=1; AL+hErGgLld1kdsXdc3gO8zsytY1j5xyLW+MlYIwzutT8lgLstZyUU46q92L/dYhwOF3tuWVDa4Et18gg41o220=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhxDUaA2vVQrRKWeZcEKv8Rk3nWoCR/9xNp//4rbwalddac/l5
	YITEC6pd44+Xuf63bTJpL9W5YDDz2r3+RGVc3yrQFul9jMQLtmxdHO8Cks3cuBwb8Y9Idye5
X-Gm-Gg: AZFdTZdtBG4CGl1kJIbfpe8Pn0fba/9bErjoYr9tRqutfeUmMOCYi5BwWYy/9LnVCRC
	HM51w/C0ZQAOFhcHz7pCfKiujcuLsa7l7MTTdG8vG3ihAGErfSNToRj+vl85FPnzA8XPrVHU1Rw
	2iqu2hzdALPn8JLt45C2uz5DAtzMEh23zUYVdZMp9neiQos4IWd1Ry1vtH5KxP5NenpBOOJ3th9
	vDUo/A2NsEaR7cfx0qtybNnLSpuFrrIKvIGysLc0+gFdNhSs2pVHD+sH6a/uLk5mwMGRuxF4ZzH
	u2PGRTHhwFOCN/tnaoCVJGyjYEGbUAAosVovKDaBfoPkftXh6z9W+oC8oJ+2BL53q/xK3kwAe1f
	CfFWcJp9/MTHPjMFSHYTixyXSSFt78/9uY0dTK3kC8qq0day0U3DF5M0h5xpBFsRxKw12tGkH9v
	ze88l2A03yO+jZW3RxvSjJC6/QGVqqaejp2zv4+CVR+D29MFTu+FWJ7tsybDwt30tre7iUC4RQv
	/ACRrgcVfHlw0paXfufGJDLIW6KrwSBfi8Tph/Ki7UnKRhIg16K2j+35kxc6SzVphVg7toLCvrY
	yf5mASfqwUEZ+S+VRKTGP9+eaNnM4y+cJd8XbNVvYM0M3cXbi+LgCYY0kMV4oHlBDOzuyqgdBsF
	oJUhZkXFLfFw5XQ==
X-Received: by 2002:a17:90a:c10e:b0:3b9:461d:70d2 with SMTP id 98e67ed59e1d1-3b9461d7134mr828302a91.20.1797386211764;
        Tue, 15 Dec 2026 17:56:51 -0800 (PST)
Received: from LMmOS-ACMY47NJV27 ([187.15.101.98])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm6834140a91.9.2026.12.15.17.56.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 17:56:51 -0800 (PST)
From: "Hoa X. Nguyen" <nxhoa96@gmail.com>
To: phil@philpotter.co.uk
Cc: jay@artiphishell.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] cdrom: bound the device-supplied offset in cdrom_mrw_set_lba_space
Date: Wed, 16 Dec 2026 08:56:47 +0700
Message-ID: <20261216015647.25184-1-nxhoa96@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <ayHFX-yYtapk1wov@equinox>
References: <ayHFX-yYtapk1wov@equinox>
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

Hi Phil,

Sorry for the lengthy reply. I will keep it short next time.

Thanks,
Hoa
