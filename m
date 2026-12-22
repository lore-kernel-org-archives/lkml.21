Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975497;
	b=Wc/+d6B0zYN2lZSD6yZG1s/v7uefPEk1egTngBL8bPlO8P1Cw7Zi0qhAroue3uZpowNJ
	 PSMwXRzg2RsSJeoDi27s8gfPfZVBBWgL5sLPKvut7ijrAH4WZH6g7YscdwiAqj28kOlsS
	 Do5OrNbo/eAwNZ6V7KiF0lk1xcWEdneR4gm3hVLab4f6YedYLuf31Kw9zcRpG9TUpZXoO
	 2dpqMOSvd+WKol/EgBIQSC2BY4jrclepA3Cb26RZfZna5jSgGcLYoMHaK7/poXW2s4oVL
	 SYXgfR9mQHwvueVsqQ79fMFBRBW6XLo/mkG3tKlaU4S4UwXGswtaeze3Cj/+mqXVXZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=7txeMCC/CkvOSvFuVZ7OEXox4y/Ac6fnCEJNC3KyKhI=;
	b=G4W2tSJmK/8YrvuFD2HY/a4c9taawq0jfuONUgWkuC3xNCBl1+uiZ+gn6ZkxJFDqYF4f
	 WONtmVYcweSryj4ypX76AlW5eYiRj6BbS8LAxIEWDe9jvyAaAZ0ACLXFf/DxIwEpfWBl7
	 2EDphQtXeqeMsup5o1StFxyLvUKuB1cgWTJFaVq83cIW5IXOP0eRWzW075gLJEYwq5xYg
	 5O45FMnZldAH3gM2F34m5beiR5syVusA66gc14TFeryXLn8wH5XYWt4nF3vib5TazBSP+
	 7DjEb/eHxdIrGGH2hzkxP+KsRYFTl2bx8Ey+0Eh6Rj6ovD/sP8B2v2Cs4kJXqfLqPDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PDqs2Ecq;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421D0606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 421D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PDqs2Ecq
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bb6edcff86so1579845a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797975496; x=1798580296; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7txeMCC/CkvOSvFuVZ7OEXox4y/Ac6fnCEJNC3KyKhI=;
        b=PDqs2Ecqo1eg73p6NPmGkMaHSMbbRlzETCk6Z7p+WeTnFP4BT2VvNrVPlTC066I1Ml
         gl3UkkdkG4oC7ZSsXWrtFHtv2QrfpV609nGirqR9Ydd8hylH506WFw/LheBRs2mrCB/F
         89DMnewJ2flFEDgVuyV6ruar6oCgE0uZJm3T691N8WLXdivurogHh/Nl5eOwr8Nqv2UM
         gdAtdBDO/lFXa/HGiutHKYp+NamkCdZIUVEcQhXO+nTLdtgi3mK3nv09tKz1oCuvFDiW
         xtklcRQ6IjHjGGVTBIH4Z8uD6q44ah5d0eWXDCO1ki6JJXzNTuS3NT5Gmf4Xevsbq5g6
         bY4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975496; x=1798580296;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7txeMCC/CkvOSvFuVZ7OEXox4y/Ac6fnCEJNC3KyKhI=;
        b=pqX1Da/9TLCrFyELsuzsUq57R/ie2RxWIPx4R2Qt7GavmFGtRQKoBJnOqiOkd9nYxT
         NmWqcxo4mlv9kie7jJg8vYCQjI6Ihwn64Pa/3mCbKjZLlNgKBLp6/z40mlTtwkuB9gYI
         Oz6nHYfVynz34v1CVcS5ckfXvIc7rYiNiigGxIoL8FVcJe3IhTcfAOy5SMRpbkse6aHc
         /OGdej/IRjUIcXGpgj18UyTh6m67QF4r/cr0cUuUPG8Q+b9a7Sdc2zl9s2Nc7/AMn+qG
         PavRq34oSHcU8F5KagA1k3jhobisHFA69YXjixjdWixegIi/zx5lcBCayOSw57dfa34C
         SdlA==
X-Forwarded-Encrypted: i=1; AL+hErFftM1eskToPo3HhROvSyY4+tNI1nDM2QU3gcyvPaWaBxjE5iWjevnV/RiOIJIGA4ayqqz9t/xzMjwO/uA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWmzNYIYWZeWXEehrGkfDfHQ+En8gXANLkqzi0lYzgMzVxUJx1
	9HV9RmclaoQqBRGofO+NyqBYl43DCtASG8sZAi04fcj21H0IqykcLW7MvJuX9DAKBmGFL1xQlEn
	rwuUCq4SiWqtEMrnUIXmwjAq9BooWS8yyOQ==
X-Received: from pjk8.prod.google.com ([2002:a17:90b:5588:b0:3b9:5669:94a9])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:d153:b0:3bb:aee5:4a4f with SMTP id 98e67ed59e1d1-3bbbaebb14emr2138275a91.9.1797975496329;
 Tue, 22 Dec 2026 13:38:16 -0800 (PST)
Date: Tue, 22 Dec 2026 21:38:15 +0000
In-Reply-To: <20261222130110.2516381-1-zhanghongtao35@huawei.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207125723.155345-1-zhanghongtao35@huawei.com> <20261222130110.2516381-1-zhanghongtao35@huawei.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222213815.663324-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 0/3] PCI: Lock reset devices from a topology snapshot
From: Priyank Rathod <rathodpriyank@google.com>
To: Zhang Hongtao <zhanghongtao35@huawei.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	Alex Williamson <alex.williamson@nvidia.com>, Alex Williamson <alex@shazbot.org>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Dan Williams <dan.j.williams@intel.com>, 
	Keith Busch <kbusch@kernel.org>, linux-kernel@vger.kernel.org, liuyongqiang13@huawei.com, 
	zhangqiuhao@huawei.com
Content-Type: text/plain; charset="UTF-8"

Hey Hongtao,

In pci_try_reset_bus() and pci_try_reset_slot(), the save/restore
helpers still walk live bus->devices after dropping pci_bus_sem: a
device added concurrently after the snapshot trips
device_lock_assert(&dev->dev) in pci_dev_save_and_disable(), and
list_del(&dev->bus_list) still races with the walk. Iterating
context->devs for save/restore too would close that.

Also, an inline array in struct pci_bus_lock_context would avoid adding
a kvrealloc() -ENOMEM failure path to aer_root_reset(), and
pci_try_reset_slot() walks pci_slot_resettable() twice under separate
pci_bus_sem acquisitions.

Thanks,
Priyank
