Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798602311;
	b=HIsLDsIWddq8gTEWICo6A+9btn25iZjoTyKUnbLlHgRkRHflenaBLYz9f+hPMU4t97AE
	 6FsaCn+ZMHXyy5JLuznD5hDSrmxUu0KnXCb9hWPqMytNBz5uLRyiwZmsFRz1bMD2E1nwt
	 9GRBvTWg9kmBh20SrnxyyqgysCC15BSnzEKDbj0YIeqLuA9S7pX7wPY5sLRuXxb4Y+RKC
	 ChbRl1+ERsB/h2eIwK6kYKcTnjqj0dNqkYwckcI00DjSe0vLsY0vT3bHMxqRAS2UeptfX
	 aP0qcDE5PfeRRCUQI0Y+fAygL5/WKXgpPvp3ahhPafStPa+bSkzJNcwniEdW70p3I8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798602311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dEEAXl/XX+lz3I24jrO1daTUj6/JpQ4U/gRbh85xJcE=;
	b=qT3W0FSf/5MpnxweHDnID5ek0aPHzSErrfNpfStXLHOj48OrPrwjhCdUE/WPLCJ9BQuL
	 Cw+B9VZ9GMELQxnIAbRWEUduRDP0q3u4uWRlDP71hrQR8BzT8NF0FXL1hN9iSltnPiMiH
	 O+s2NR9zQIGdE1Z3kfIbTb4XXi8iqXh9GSpqOzYFVhIluG3xiC5O7OL90y5XA2LE//ghu
	 Zh/IDBMC1pfnJPzCXKR5ETM2c6+Aw/znPzMtquFNUkbcNF2VVrL5lK19W5hvgBHyKfMK2
	 AfQXDyljM+HPwP40ciZdXCOyttAu0hcxwrHp4cVsHTtNINqgQzWInSb88Tmqo1LtLvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chalk.ai;
	spf=pass smtp.mailfrom=chalk.ai;
	dkim=pass header.d=chalk.ai header.i=@chalk.ai header.a=rsa-sha256 header.s=google header.b=jfnnwF0E;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B549606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B549606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=chalk.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chalk.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chalk.ai header.i=@chalk.ai header.a=rsa-sha256 header.s=google header.b=jfnnwF0E
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c3441515fso876002585a.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:45:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chalk.ai; s=google; t=1798602310; x=1799207110; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dEEAXl/XX+lz3I24jrO1daTUj6/JpQ4U/gRbh85xJcE=;
        b=jfnnwF0E0HwWG9ZeBz7LE6v0lbxtDDTRsoeRPmYFNOt35IJuOY9Gxcb3A1tfsTsDk2
         a6jie+ARIC2rd4PeNqEgOZzc5PUsqKI3FLYdtjYSMwJrXJO77u11ogqCF3iG1HxhNqex
         m51Q2C0dp1VNZWvNckR/F1V4VlBnQTybT5AWbnUYYmgNV3fsM9qrayB0v91XiWMGEjsr
         v/AJn+2PFG3zUDnkKSqYBGhG7hh4Jzh+ycLKR9vrliqAX3zhEgDqV/jG8rFSmZ7XvS/i
         yRn4xMdSzs5Diy7nTPQpz6hpPtpgYZlU6r1Cbkq1Ir08lU3hq2g4K6pnc1bsdo8TSSXQ
         XVpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798602310; x=1799207110;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dEEAXl/XX+lz3I24jrO1daTUj6/JpQ4U/gRbh85xJcE=;
        b=m+He2eHXFAwomsbwD42OsdYjM2DGvB06PSteLe6yTcgky2GyltyXoCflBsYBlMi6Yo
         0D67DNTzfN/1QBOBO2bK+oq7GG1IYOvXVa1Hb6wR8AIEwEiFwP4GuQdlJ06xpe3Jv+Oz
         LDMni+GDu8mVWY+uBwTZcQhXP1BQsjmkdMVkjw+x5Lzvrz5pbcrtpqC+PYbDjZJPuEXb
         cesdF7+Csh04GTBcJ0H7/zWa5Dt8j+nQexWhcdJmXuBFvGHLWV3QE4xvEj2SHrFRafDe
         qlKnC42j4tumb0ep8e1aNHnV4oyFDeZtbdM/ora+C1O/1WQFkWCa9Qs/sqLBZMBTZNls
         nWiQ==
X-Forwarded-Encrypted: i=1; AL+hErHdf14rCKbr/E3sCIND3OTNgE8AcPTELsN8ANATQ4ZCdsUk8+ilr85oUzGdsXX/vtt51A8bprGJFdPkHTA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEH5n+ooxfE03dQz7OLaH1DFzdxzuq5i/HeXthDA32zHmciIA7B
	PxrEYpgHwhnuDT8iv2Yok6KoBgKaWwPPNm2uFzXjnwE1+Jebg1rGaPAJVQFZu+2ObjM=
X-Gm-Gg: AZFdTZf4xpPITMWX4Qvc82LPEtnF1cpy2DqW8x420WGYJlzKgpekmreH/qp20eQNNKs
	Vkh5nueFFvOs66cwXMifjGhE300+Fz1qIKbyoaKgiFma9hBA+/aDZVp7AO0vOcCIW5XCT/sv1b+
	0xSxIhUU/CrponM5XhCSbN0mFJ4hagB52kfU0RJdFqDsevQUrJSKAT1UBwldgESCf2ROiG9p16Z
	ZUukvN/HZ+HU54eMdTHNWfmpoEjvFU0/LBxTKQwarPkyQXlbBJxvIfmWN0GEYSYzyQFlwwdQgb5
	c2/g4XxT5R6hZPA/IsqkAmxb7hny5SQM68383Oa46vi92987fBg//rz6Famprz4KHpuytA7a54T
	KEuwvUBOouVdlB8s7wRqwcApOxCnXLmfWtPbwCBnadm29sWN3dGcifDJ9DBykxLo3FkxosHfcjx
	dYrCJog0ix2hGuMs2zfCqoPiUbE/SKWfgHAi3oxG3nJ3kV8GdfZlFE5hcRjmUWkxGiSghkVBqa1
	OrusWy1FAlDcX6yoGfJ/FsjD+gAG4SKurQlgg6VE8OScw1cavfICPwFywCVZdm5lWF4oUCXvsl/
	JunL0dTd3pWa2bG+NOksNvDu7+TbGHsGtoScdhcQvXjJUn7hNpDwKk4wkxpOJzlF6Wlia1lPEG3
	dtrEJOGvCCE26oTGUbaprKdOdK0Cx4X+zlxdwYiDgbW4Q3XzYdhbaRmvvltecueHSpNTH
X-Received: by 2002:a05:620a:28d4:b0:953:d461:f2bd with SMTP id af79cd13be357-955a15b8954mr4429252185a.9.1798602310229;
        Tue, 29 Dec 2026 19:45:10 -0800 (PST)
Received: from dmitrys-MacBook-Pro-14-inch-M5-Max.tail0de09.ts.net ([2600:4041:423c:2700:ec8a:62cf:618f:c351])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dffe2adasm2473802385a.35.2026.12.29.19.45.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 19:45:09 -0800 (PST)
From: Dmitry Spikhalsky <dmitry@chalk.ai>
To: Sean Christopherson <seanjc@google.com>
Cc: Adrian Hunter <adrian.hunter@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vishal Annapurve <vannapurve@google.com>,
	Xiaoyao Li <xiaoyao.li@intel.com>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Nikolay Borisov <nik.borisov@suse.com>,
	Yan Y Zhao <yan.y.zhao@intel.com>,
	Kai Huang <kai.huang@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	Chao Gao <chao.gao@intel.com>
Subject: Re: [PATCH 5/5] KVM: TDX: Add sub-ioctl KVM_TDX_TERMINATE_VM
Date: Tue, 29 Dec 2026 22:44:11 -0500
Message-ID: <20261230034411.54529-1-dmitry@chalk.ai>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <aIzu4q_7yBmCIOWK@google.com>
References: <20250729193341.621487-1-seanjc@google.com> <20250729193341.621487-6-seanjc@google.com> <b27f807e-b04f-487d-be13-74a8b0a61b42@intel.com> <aIzu4q_7yBmCIOWK@google.com>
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

On Fri, Aug 01, 2025, Sean Christopherson wrote:
> So I'm leaning toward keeping "KVM: Reject ioctls only if the VM is bugged, not
> simply marked dead" (with a different shortlog+changelog), but keeping vm_dead
> (and not introducing kvm_tdx.vm_terminated).
>
> Thoughts?

Is this still the plan? Adrian and Chao were both fine with it, and
patch 1 has since landed as commit 8cd280282d12 ("KVM: Never clear
KVM_REQ_VM_DEAD from a vCPU's requests"), but I couldn't find a newer
version of the KVM_TDX_TERMINATE_VM patch.

We're evaluating TDX for GPU-backed confidential VMs, and slow teardown
is a real problem for us. Two shutdowns with QEMU 10.2.1 on a 7.0-based
distro kernel:

  VM memory (cgroup peak)    time to stop
  613 GiB                    22m06s
  687 GiB                    24m20s

The replacement VM needs the same GPUs, so it has to wait until the old
QEMU process has exited. The use case is simple: the old VM is destroyed
and the new one gets fresh guest_memfds. The VMM only needs to be able
to finish its cleanup after terminating the VM.

If you have a branch, or plan to respin this, I can test it on the same
host and report teardown times with and without the ioctl.

Thanks,
Dmitry
