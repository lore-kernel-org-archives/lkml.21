Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963878;
	b=qSUkd7Q3UmVJfQvOy+u6qdDvx8To0IY+RYndRgTJJTROMGQ1G9y058kJBREfvyVHdZ1x
	 rXfLMIUJLvzsXCzjZCuu73XOINuC1MAWGBOIx6Gw/qSDuK+Y8xrcjmThvmB/fj6lebquH
	 ZGVi4kkognEo1hYUbRuVZw+l2WmWGQ7LG8N2lPd1rcYizVqDwVtzxiY0ScLJMyy9AC7D2
	 UHUgRMXPpKpZfE7iFmtS+HbUerq5wGrB+rFSKsKk7Q3x8mh1pt/ypgwjDsZWMWKrfQgYM
	 s3gI9setMiB/IVqfaNncSVAlicxApRsT8+sl9a05F19hancN7HOPe3raMZmGmpHehgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=3vVXPkIG5Eu/uF8+zAHr1ozehqsLMZdD0LlSTqz3lac=;
	b=UyTEAmL7d6s5NCTqPR/k0CXPuXpRIRyWxwLY9viv20JWawb9CqcU297m9oPAdr78ZEoX
	 Y5qfHDk4D8PsbDKq6LVBNzw+0O8sLLp3/Ii9ieWZYGu4oCwTtxQfVXtDFInj6Qd7c664C
	 grwQAPZyrg3woYIdKlZQ2qbUwxgz/oZt7LboMQxN8Er9rz1a7IMAYW44qR9kJpCYO2vyQ
	 1no8XV2Qks7i46X12I/RWD9VViuPQSUGrxBG1Q07pQeE/DtZB6YIAqV+WqD+4NbO0Eau3
	 2Y8rM/iw68zd69lFdyQQMHn1wK9v/Xzp1YRmbuHXOu8q92ccopdSYggl3lmbvAnVmYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OZCuceL9;
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B866606A698
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:24:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B866606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OZCuceL9
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f13f7adbaeso1054148b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:24:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797963878; x=1798568678; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3vVXPkIG5Eu/uF8+zAHr1ozehqsLMZdD0LlSTqz3lac=;
        b=OZCuceL94cZVo5lZT0BtUW52d3suHT25/NlHu7Ggt2kdXnnANZg+uDiZz5i5brvsFg
         8AuDkDiP9aD1SjqRw25Ry29uovmjVT2qVrN6wzkNcv97dgGYFMP9t8tOqrMqCe+hVlJE
         LOVq8RikD2wd+XFNmaasgf1W7uS/M9Y+Q+v9WoUCF9nFwmPahbAJSRfBu1lKuwOV2EDb
         T2xh8aAJVmn9aV4xQf/be+jkicnYGep7mnjiWM+3aVlI7miijpRZhp4Roi2kc6sZgMy+
         AHtpqkiwIpaEMdVPO4H/paF50wM5c7knLDHZbgdFZBzbl+fBODutXrsCr/7AcmqzaEh3
         8C4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963878; x=1798568678;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3vVXPkIG5Eu/uF8+zAHr1ozehqsLMZdD0LlSTqz3lac=;
        b=QIxWOoAcW9kEBZtbiNsyx7qoAhyDREqyblaaPqTP72PBllITqo20dJHLVVOj9RlNdN
         2rgGqI64BWRdnGxWfepuC7rnEQsx1fPy+16nWYEQRUP7g5h3xi0yONGejbJH3uETe3W1
         xX0JsPzu7jwyoItWJigjl6iL2wDCYUplhxWYBUXT1JD2XCLoj43tRGQecSWbvWCSXP+m
         lHCzulWsNk3ywst73rs9FWpGinMyFem9lKPj0I2XRIRZVWVArADbrKPP5Q6QY47105hc
         L4iBDsu3xZqO39IghxonsID9FRBzw6YgxbqsifEEr59Qh5X1bhNtnWtOqLJnvu9KyioC
         aKUg==
X-Forwarded-Encrypted: i=1; AL+hErHLNPJLM4qWY7yIQdmWHt7iLNYXo+b7AlS1or77wpNRC/JTDvYMjoUT/58tRXkg9I+DsQTTlhGPgcAb1NI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFef2NsW8ylCpgW/d6IvkSbR28kyAG1hIQ887kEPw1eGGXkiu3X
	jEID3HAvQ2FmIfgMEDULKAozIYxnkc0XbZ/sOOtnBbofAf+MM6iduUc0ZrF4xoBmRzh5qvP8FHI
	V92n0LFwezALzxpaeEW1mIojNkvslvCz//A==
X-Received: from pfux21.prod.google.com ([2002:a05:6a00:bd5:b0:895:484e:a34e])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:4654:b0:8d8:35fe:f54 with SMTP id d2e1a72fcca58-8f274d7997cmr2964807b3a.32.1797963877560;
 Tue, 22 Dec 2026 10:24:37 -0800 (PST)
Date: Tue, 22 Dec 2026 18:24:37 +0000
In-Reply-To: <20261221102405.89867-1-huanggaobin23@semi.ac.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221102405.89867-1-huanggaobin23@semi.ac.cn>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222182437.236907-1-rathodpriyank@google.com>
Subject: Re: [PATCH] cxl/pci: Prevent re-arming sanitize poll_dwork during teardown
From: Priyank Rathod <rathodpriyank@google.com>
To: Gaobin Huang <huanggaobin23@semi.ac.cn>
Cc: linux-cxl@vger.kernel.org, Dan Williams <djbw@kernel.org>, 
	Davidlohr Bueso <dave@stgolabs.net>, Jonathan Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>, 
	Alison Schofield <alison.schofield@intel.com>, Vishal Verma <vishal@kernel.org>, 
	Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, 
	Richard Cheng <icheng@nvidia.com>, Ben Cheatham <benjamin.cheatham@amd.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Gaobin,

On Mon, 21 Dec 2026 18:24:05 +0800, Gaobin Huang wrote:
> Hold &cxl_mbox_cmd->mbox_mutex across clearing
> mds->security.sanitize_node to NULL before cancel_delayed_work_sync(),
> and check sanitize_node before scheduling poll_dwork in all three paths.

The locking around sanitize_node across __cxl_pci_mbox_send_cmd(),
cxl_mbox_sanitize_work(), and devm_cxl_sanitize_setup_notifier() closes
the poll_dwork re-arm race cleanly. +1 on Sashiko's commit-log note;
with that fixed, feel free to add:

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
