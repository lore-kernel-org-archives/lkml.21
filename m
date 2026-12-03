Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796277954;
	b=LELWBSYMzrTDA7twbkYzdV20S5QmspMMQlPZ/j4jGJ+pQIUt1+9OEbxggqKBv11gIJMN
	 uXQYvx2XSZIiruyj7SQFskVGkQGKnoJpaCJ9sMHflCoLEyEZjOAMfUTVQ4lk2jpC4Xdr6
	 0PYN1UaSHbCpXzp4op17JhA3ceqY6f8nAT/5Yrjd2ixYbcUc8Fwm0v/i5AZQCb7vhl5fN
	 78IrGXaBEJHXi8vSIqB228Eh41uI7TpMQAk87MB0VhVHVCeuTXnJfyR7v+R5CBs4tiHZv
	 uFGt1J0nm/1armChZ0qi59ldpGNVJdSqdBfcVWy+fhlrlepsD5ItsiWrhfYH8jwyl2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796277954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I9spDgEve2x5rP/EG0vnilQwRYBOFhECe3ymMgDubvE=;
	b=AF9ZHfia5I0BBhQy5PbDLNoalbUPMBEZtICNgZUXVG687tOw4Xu4SJ2OYjivC19jAAvg
	 kLOHmXIlJlp35Ca8CA+0GvXphTCuTr4G8Z0EKg1HIDTjEsis8Q5q9nMIM6eLlxdhGn/RY
	 53KIq114ybMhwCIZ4XNiFyzgSIMqvJvU84kTGbRiKMl9DN8h/QtJWL2BWZQnc1VESVZPT
	 hYjY77RZSY5w3Wccqnb7Kk59YKktBFr2pfPF+Lplvl0yY1zb1f5fs8Pdb/2AEVHyjfb7t
	 w5nPwk+tevOurM890sf2STmxwNj8JbbkPOZCptkF7OJkc3WUN3QyUhYQqV2NaGzf1Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SF/FApa7";
	arc=none smtp.remote-ip=74.125.229.129
Received: from mail-dl2-f1.google.com (mail-dl2-f1.google.com [74.125.229.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 491EC606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 06:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 491EC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SF/FApa7
Received: by mail-dl2-f1.google.com with SMTP id a92af1059eb24-1b56273f6d0so764594c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 22:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796277953; x=1796882753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I9spDgEve2x5rP/EG0vnilQwRYBOFhECe3ymMgDubvE=;
        b=SF/FApa73cuctte1jIwhRzU+1taHXpyhci8y9oKU35XQtlt4Y/CF2ycaezEHBaKKcQ
         p/zCxRt8HbEiPgHKYGLVK+v4pNTl31cfG1G81ZwMPxP7S6wZJaPch0F8omRIy0BtvDJE
         y3qt/iuJbHiefjNImtJKasLw6s+fAuVBRC52MiQxlt0i5rd5k/xrIfCxXkzq+xTODliz
         LVIJBbC8ycJDfKxTKndPdmxMltmIcBAJF7OfkOzPxrn2swRADIQSdpNn3jWbHhCOzwm9
         SD/zcg0KiKQ7wuAit50CUacjLvXKb1TjCFBbS+/9CDk4h4fjZG3nTnEbswBLXIkyoy7P
         w+zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796277953; x=1796882753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I9spDgEve2x5rP/EG0vnilQwRYBOFhECe3ymMgDubvE=;
        b=Xfhop9DGRjQZfliOub2iYaSCHt1yc7CvV8Yzt3DGsrBjieeFp18E0kNFflmWTk6Vmf
         7GKfdva+iL92jZm5Sr7QbZ1aJZvI5LVdWgqXbGz8bQ+/DWvUAzjPWNstSGWUJ+LGx1Gx
         0bwhaOscAhCWTIXbM326JLhOJ8LELHZxK7rzDSB4lbl/i8ZTW4cLSskqivTTZTpbMNHi
         HczhJ2Jca33rzZ61iJjzjSz0XSUxEDKKKzsfTEljyUjCSizdzwVP/W95CTvJHdlWei0T
         4ZuN4pq2932BH1ABZozrAXDbST5gteIXWT9d2F/Gf/kcr3svVmWxZUrmYzJko2OnQDrt
         Wyiw==
X-Forwarded-Encrypted: i=1; AL+hErGwmiZeDXhaAGjYNnPTjXrXNEuVsqYZdSc4q+S1Q8zZpMJZ51XKCN1MP6hlxNRgx+537PsOIjZBU0On71E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9OJD179tRQ+5ETM6fFrgU2kFAM7ESdaMEL4fYJblOUh4laK7LL
	OobLuis2qctHx6vOOq1csJt/eCB40l/XtAkD7D8t+lpGfF9a3Uwjdkke
X-Gm-Gg: AZFdTZeK/5YHb/iAavYxWR4HpuUMeqFPe4eA/jiyF02G+aR0qWqZL0kwxZe2zULLEcL
	RDrJwUZiMp17EQGkPAKTgg78FDSUHkycgzLMmUKXF86MFsDyhShAwETlwMvbiRDQxrse9/PDzJN
	xVPzzVy240qKutQZUCb7OpwEUkQqF8hfvA2iiIOjBHJoaVlfUnQlxSoRR5e1BACA+vZLYnQ15M6
	5OrmE2jVzD37Ypav6hcE3qq/rKETeWn+UxX4c6LO6Ki1vQhQ2ZqPX0RxoeFbPJYaYvLN3P0VkxR
	2Etr30dmk+UzuPW4/gRTtZsXKP8ztK7vFf/6CFul8iffJwQjjhXALu9z4hnqFpAmO8u+u8+ZsfJ
	ZM212sPKq8RZG+f5zRm2lCVpnnOjOCqcr6KtOe0DFB74pixsgUmkttk8pTdYie6VFSafDOZakqZ
	O1ZVbBpiElGbl1R3IW0MYvZXEIIHcUGHbGnVEL6rQ+DY8KKPOcvSA0J/yuDUJHQI3WWe3z+a0CU
	E9zMrKmBRohtPGr74eLmZrV2h6mecDpTTfuI53j34o5S/ZBjlH1rBj7BDpWu7ZWgwh5/TAvZlTl
	Y3Kwpa3g2+4ETdkI9qtiKPxXvVehrNXiuvw6p4/Yoasv7ii3rl8ib+VpwaMkKVX2WofZp5CQ2zB
	CXYw0HLg=
X-Received: by 2002:a05:701b:4516:10b0:1b1:251f:d732 with SMTP id a92af1059eb24-1b5568e1e20mr39853317c88.31.1796277953277;
        Wed, 02 Dec 2026 22:05:53 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c1142sm96061209c88.2.2026.12.02.22.05.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:05:52 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] KVM: nVMX: Check the event injected into the HLT state on nested VM-Enter
Date: Thu,  3 Dec 2026 06:05:49 +0000
Message-ID: <20261203060549.39268-1-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-247213@kernel.org>
References: <sashiko-outbox-247213@kernel.org>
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

Right. vm_entry_intr_info_field keeps its valid bit until the next
nested VM-Exit, so with this patch KVM_SET_NESTED_STATE rejects the
saved state of an L2 that executed HLT after L1 injected a #PF. v2 will
check the injected event only when a nested run is pending, as is done
for the guest's IA32_EFER.

Thanks,
Zihui
