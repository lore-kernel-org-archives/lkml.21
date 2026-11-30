Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002501;
	b=pEWgMIXIyKC+HTIQ3E190u3YMnLOb/5LFXMrXf7OqjwavTN9UTky8iom7KevwAQ2iczR
	 QuxfXE3KWH0yWRTOjoeW0AWE+6yACcs6CrWx7ANIz6hjNlfTuHuNk++nxJH5OMLtUSo3W
	 jXQOCB/2tutLx3GR7MYhIvMRFCIeiuHI/cSiTuLsD+mPtlmg2AQT20EZjsmB7WetoM/bf
	 3P+PcaQhfYjbqaihpGSU6fXAw++CGODG84JxTKIRgpvFb7fWMpi3q9/v3gaBk2gqOFk0v
	 ZhCetLBpQZEUgWJRKruLSmS7JQkB0lZm80gorWM3ZqTJpVx+ywAFXllqjWpOfEqwJHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4ac8aXaJXRn0vTaWZu6Gpegn/vQuKmQzyriXv20c7ss=;
	b=BvHnrEGH2iuE1wCquJ2HXt8kHh7/5mj9KbY5jA29xvQX1j9CJ6ALcugAs0qTN4E/anA5
	 TMN5rwzjBhuaUu0ee7IHVk4MioWEnaieZdp8+9jI4WLdFxaI+Hm2iwf+e35+/FQD4dlqk
	 G/eT71att6+cquDZKmku2Hg84c/Z/GuOLkSL9AKfZO5r6qhvtxYUjKIUa9ygfkBJelYG2
	 9Lw2l2eXgHDSzLtkMFwWQ7sxS9lY9Pwz3ef6h7126ivbkUVQLCTGs5u8vNz40IKdjWmdV
	 QDJOarSf1EnIePDwaCkutIlRnexixlxe9rNYcZQ71Aq3OJkYHJKyalzGTZ8VeF+Wy5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Tsm9eu4w;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4736A606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4736A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Tsm9eu4w
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f06ff94acfso45405775ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:35:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796002500; x=1796607300; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4ac8aXaJXRn0vTaWZu6Gpegn/vQuKmQzyriXv20c7ss=;
        b=Tsm9eu4wZ22hnyE9jSSqKrSESgnp5+qHa+TbH53VuqyydSd4eg2f81ljilKpwgEv1S
         sEuTvjpneZZ/yf4MzDVLlRBkk/dzXOQYHwOq6l6gElzzncK/hlUAuz4MKs+IKjeSVXiK
         cqo5vDkHvzs+Uxwrw5pYS5xhg52C820PoUBEQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796002500; x=1796607300;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4ac8aXaJXRn0vTaWZu6Gpegn/vQuKmQzyriXv20c7ss=;
        b=G0U9w5HDSUy0QETsCSgtbrr5D0CYLYDe6rLl8OC4+jP4wxf6OG7qClvnLJkKWr8gT/
         MtagXzzEggCtMiF20bjLXshmVHYLRvhgvhYPEv8ke0t5Fb6prUsiMY1X5h14LeSOmzFD
         9fVeF47lQbFHsSP9EhnQIvYHfjw3c99yNDeWoALBehs3Rx0Zhadan6gpc9JUJf/vhvkq
         oz8+12SyRF4/4Qhh6ovc1kz0GVKczYV9NhKPwuZbfF9ocCTmWh2dqqNc31opC+ISO76D
         zPXjCnlJbq0FnFgsb2bPvdN2Ab1f/VJhUTFDbhRZVlm64GoEVl6KPTZeEG3Y5W2vC487
         Skig==
X-Forwarded-Encrypted: i=1; AL+hErGSN+WJdWn1MqRF9d9WNMqUjvf4h2kaJQ6ExL6ZPHCSe773t9aZhVn/WhddBa9mIqfFrbd8qxAGJMFidxk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rsjsK8eJ9+6zNfJiP6o8kM3LJdnuJkjbzHURoscxALio8YVn7
	z+URpjXe5f4UyzP9ZImlWMxl9zwaaKmEBcsI3rn5tlCur12uEu9nH1Hb25HuLtetLcPsz6myscF
	PNJsfvX2Ndg==
X-Gm-Gg: AZFdTZfKuFUFOEx3b9Bt7NFh4j2tbhig1m5Qupa89lXtq0JwCWDg+tdQlSJ88gXo+hs
	NnTUt16kwiXzvyTup9VqKNmGslzTrJMDoy8KArA0IqVer0djhv3rud6yivsUreOg+aUBzY1Az7o
	r7ejP95EPzpPJxe8yPbC71Hr2NUAYXZn50y7gLmPcFovhnmnz08hKVzIPxXRS7PhhKk+HNjsKDH
	Dmqba5zDok6VRZwbE18yymJQmtoD5ndQwbcm4jKsqw3eUIaJnZzTJqU0Z1hiqh5Ztee44e7KLEO
	Q6PM/ockaJ1r+P67TRtA4T9InzBqvrYd9xj/tkA1lvHxj5A21OcjaNo+1UYU2Sz5iYfVvP7mQuY
	qRwwmnosdJ9gp8/u0yJ+Zp3lgpb3+jg0eN5cMW5s7mHUYiOBvqgQaSe0JfiGnzXK+1skl0/jIAL
	0MWNylEmkQ7umbY7nr53cxLoXLWDU2QW4d/Qan7nlEkHs2+3pF+TkVWnRSovxpeZCMu+1Emv45F
	/4LdSLkafSFnAxO7IbYU9uoj0UhpIHG2DJ4ZFsz/LsUft/SIYL1XgjYNsSDIt5lxHMKRCofylOB
	bULwrfRzl5OZWHXepzVHBqDcriNiqYJmwj5q52RRjS4FiuHFNiXqQk2lTqcsEdB0xAg7rR+2ydp
	rHoPrabSy0O1l0QACiA9J9h7PytPB1Hw5U+++eGSDXGt4sLuA6Uwz+RKWFvS9ZHz84B2RIOdXGI
	zHxam0VljtjQ==
X-Received: by 2002:a17:903:1aa6:b0:2ef:ddd6:7176 with SMTP id d9443c01a7336-2f09ca7f39emr213845585ad.70.1796002500612;
        Sun, 29 Nov 2026 17:35:00 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120282sm153878445ad.59.2026.11.29.17.34.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:34:59 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Willem de Bruijn <willemb@google.com>,
	David Heidelberg <david@ixit.cz>,
	netdev@vger.kernel.org
Cc: oe-linux-nfc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [PATCH net 1/3] net/nfc: llcp: fix the 16-bit truncation that overruns the SNL response skb
Date: Mon, 30 Nov 2026 07:04:53 +0530
Message-Id: <20261130013453.1973843-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <willemb.360aecefa3166@google.com>
References: <20261123023548.3351531-1-piyus@iiitd.ac.in> <20261123023548.3351531-2-piyus@iiitd.ac.in> <willemb.360aecefa3166@google.com>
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

Hi Willem,

Thanks for the review, and sorry for the threading mess in v1.

v2 is posted as one series with a cover letter:

  the series: https://lore.kernel.org/all/20261130012208.1962491-1-piyus@iiitd.ac.in/
  1/3 the SNL allocation truncated to 16 bits:
    https://lore.kernel.org/all/20261130012208.1962491-2-piyus@iiitd.ac.in/
  2/3 the skb reference taken after the frame is queued:
    https://lore.kernel.org/all/20261130012208.1962491-3-piyus@iiitd.ac.in/
  3/3 the NULL skb forwarded to the nfc core:
    https://lore.kernel.org/all/20261130012208.1962491-4-piyus@iiitd.ac.in/

All three patches now carry a Fixes: tag.  v1 had none because the clone we
were working from does not reach back that far, which we should have said
instead of just leaving them off:

  1/3  e0ae7bac06cc ("NFC: llcp: Service Name Lookup SDRES aggregation")
  2/3  1727cf937401 ("NFC: llcp: Fix Rx memory leak")
  3/3  122c195872e9 ("NFC: NCI: Forward data received in Target mode to nfc core")

The cover letter says why each of those is the commit that introduced the
bug rather than one that merely touched the line.  3/3 is the one worth a
second look: the NULL has been assigned since 2011, but until the
target-mode exit was added the shared exit path only reached
nci_data_exchange_complete(), which accepts a NULL skb.

The recipient list is now the full get_maintainer.pl output, and each patch
carries a Link: to its bug report in the commit message instead of being
threaded under it.

Thanks and regards,
Piyus Kedia
Kapil Vaswani

pw-bot: cr
