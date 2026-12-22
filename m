Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969775;
	b=Epcgs2bc69cIEEFDcVLiA8haMpaKJbI3+tzu74ZhuXBMhLqlkoS3jc4SObus310q7lu5
	 jUwYM4Q3N/sRCXPpUy2xTHnH6W+vyH4U86mV4DJpPTO1qowaTC2IiDqK+cztgM4d4N1aC
	 6aZWkUKgKj4X6/cZGK0ZSKhaHi2hoMPex07+YA8KR+/IUH1jWh5akHtHEeESK6NqIaTwL
	 dH4bMYIYIQpmp1F1qRSV4d9elIL7JU2YT06s+m4LTd7F1a9kIParqBwOyjcw9M9MbscwW
	 UPNdiRA9y4HHprBm8s8xgjR8pYbSVa3GefFua9ovezQXnXEzZYgIPHizCg7Tgx/R+SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=iTNCCs8b9spWYTzaxbqHMZLjcTIFnt7gfLNu30HfBLk=;
	b=dhgDOHFDWLP9HCvTsK2ZhRHki5GY7Mr3HtMzTjr6LidZotfuG5EM14shLTTiEZfzYzx6
	 3qE2pO0ItNSyklzz88kDrBx586ZWbCDVqil0ApxXRTUqte9hdvbutg1dAs9buHaATjK1H
	 EG10sSMhV0TmWSq4fz4DhFo13xJKF4tDQ0/2kt08Hra7xp5c9EF7NM7ShSIipa2xh2Oxt
	 prncgmL3i3tPmdK1tEQGiyzrOC8C7PnT0zmNjd90o60LWV6FvBQTVhcTyai8g5M9qFccm
	 c4drOKj67NfYNNSPF02mYHV4OE/SJDZS1u2GG71DCT1KmKr9EYrDlmeBPBwdxZpppPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KSHMnOJ6;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B2B606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B2B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KSHMnOJ6
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so840698b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:02:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797969774; x=1798574574; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iTNCCs8b9spWYTzaxbqHMZLjcTIFnt7gfLNu30HfBLk=;
        b=KSHMnOJ6pRYlIaBCFLShiJsWdCLz7LoZj9I8oMBprbuQZ5iSeyOv4K3xZDRdQ2Q6b2
         l8sCASUsKxbEWNLFitpoq6A9Fz475YgOxAu9BAU9OIswVQ/jVKlszbYfGupcFHQZvaH9
         zBRe7i+oUCwi9u/OUcz2tu9583/sIKlRZus2bcYzFBGHtzKKp1/QWeRCeNTAaSc4Ol5V
         rd4IJVN0ISVR70wqmBcABZCeYLNgmzLS4T8XwkI8XANkHR1g6lwiCQJERkg7Dq0iKLYh
         1Wv4AhPOl6eir/Z1cAmaRm+e20CR4QUWuxzz5rWasyawVCE+gOWkQ046U7kGwIYUwS4U
         cYWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969774; x=1798574574;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iTNCCs8b9spWYTzaxbqHMZLjcTIFnt7gfLNu30HfBLk=;
        b=DFlSj0D8OwW6IWtOACFnsve4nfx4YZ/3aYJtJoug3SJjpZ9kxiDGVS6RzJGqw/8cCG
         WHLySmY1hq2YJGwPlBBZbD+3zqjskTY5mcMGnxbpLQ/K66HC2ubM+gf2SAKmn6Yv5zsi
         qqvJ8hwx3DUzKDeDeoCBHO/JS7KAgK5qCJSDy2UfinQOWGpigob6wAj+TBQ2Xa8KMMQD
         +67GD7DKj33l23e1jBUjAQ+yKdxVS/v/rcI7kkK8ooYoyU7uPb1hpOSp1Q1xs019+yyH
         3dJmazYyaf/ie9OOJdIjT6iBBI3Vua+mxoHN/WJR0cY9sIgnRXf+LpHnTj+WgUltPf4M
         8DyA==
X-Forwarded-Encrypted: i=1; AL+hErFVXgcRXmoqXidqVISCP08/sbAC5CanYzS+DOMD1nE6qx/iGZ8YKGhITFzyI2mxrVfoQPzDeoXbYiIUFig=@vger.kernel.org
X-Gm-Message-State: AB4q+uHemdAanWtqhmlGfGHB75ggPwuiOXwFgOkTThwX7b2EId+1pVkw
	x3FwIeQAMvq3iL+zo6rnry/sbMjzQ/UjnIy1J5BSl0hljFSSQ6oKYFm2qyQ+urycqFjSOtM9vID
	NoBV+O+oGPbcuHZjZtkhG4HPvifgtY2+jXQ==
X-Received: from pfbkm49.prod.google.com ([2002:a05:6a00:3c71:b0:8df:db1a:5acd])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:94c2:b0:886:458a:42e9 with SMTP id d2e1a72fcca58-8f274e28100mr2595588b3a.49.1797969773974;
 Tue, 22 Dec 2026 12:02:53 -0800 (PST)
Date: Tue, 22 Dec 2026 20:02:53 +0000
In-Reply-To: <20261221155332.92609-3-sieberf@amazon.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221155332.92609-1-sieberf@amazon.com> <20261221155332.92609-3-sieberf@amazon.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222200253.437824-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 2/3] PCI: pciehp: Return -ENODEV if Power Controller
 Control can't be read
From: Priyank Rathod <rathodpriyank@google.com>
To: Fernand Sieber <sieberf@amazon.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Shuai Xue <xueshuai@linux.alibaba.com>, 
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, 
	nh-open-source@amazon.com, Hendrik Borghorst <hborghor@amazon.de>
Content-Type: text/plain; charset="UTF-8"

Hey Fernand,

+1 on both findings from Sashiko -- happy to add my Reviewed-by once v4
addresses them.

Thanks,
Priyank
