Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626526;
	b=aJ1zE8RlG6AFSUNaTFkB7+ZY5iD0gZKE3z1vQ8a1UXL1Z+dJMbemUooSeX2fvpYU6Viu
	 yr9MRqK11WPSVVT6cE4vdqK1AUL/Qx8nSWZrb+HI8KDsKAiv4FPO/DDGo8UK7VxtqFHT8
	 wTDXME1cGaGZ7aPbccbd8Gyls5ohsOKIM6hHe5UUTFnHmiF/F7dSGjN/KV72WVRh2f+KN
	 mRBk5J8JabHe3hCH67nnNKWj/7aMk2v986MAa3BKgZVRGTb2KJchgBXe9BTTS88FdSCK7
	 IqCU6prykZ5J7Vdsk/hnjcPl6HaEUfZAXY0yiw7a+olepU1bc54j8/RInAn+9byuc7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pyY6kcz3KSEy+/6cj0u5YAL+PYDPTh9jA0u1SWMzgaM=;
	b=jWNVeF03JIcjIW1Sl9iPXK2SSoLbM2uVkPrMMUjuZICn0LTJY+eBaKQ3ary2/+U0LTU3
	 W7JNmtDQs0hF5EtAg5c9EwTlNjNB3tiCBG2cdxlZHmMwW+T8I9gKMAXxTLuKElVx02VD5
	 +bn8xWfQVlTKACMVTHI7y8jtmII3MHebmaNlSyi13OLCJHM1mSHu1de8U6OwizfukgPE9
	 qd8RgQy80LDlriRk57fLnIdiy78zRXMwRe5/oPAMYRf2r0qguEW0Q+RzYuGMjihaHHPv+
	 aGZtFDoEnvvPEJDmAruk4E4PP3gb+xgPurhNMgy2Og2IYJGGUlXtBP5mJ72HDDhgb2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WoCDGeTo;
	arc=none smtp.remote-ip=74.125.82.194
Received: from mail-dy1-f194.google.com (mail-dy1-f194.google.com [74.125.82.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 189C0606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 189C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WoCDGeTo
Received: by mail-dy1-f194.google.com with SMTP id 5a478bee46e88-386d1859e1cso2919207eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 22:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626525; x=1797231325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pyY6kcz3KSEy+/6cj0u5YAL+PYDPTh9jA0u1SWMzgaM=;
        b=WoCDGeTokexqHSlb6iZga6yei6zCaOFND4fnVqIZF+L5ZxZbDSrNqnBVAIvDjvH1qH
         1PLPTNQhpOn8KEDjMcCWNJahMdOkGiPeXizFSZNj8kaor6+vXN/1kfXFaJLrrQecKLuq
         UVqrJg/CWGAVGrAbE/B33JumieNlXqH6u7+1Lt44EzUEd/OCZn3sIO8WhKAbimmyi9V7
         CVvYY9AbyVXOyaYaPFwiL6haD/z+xrBmLfagFOQAm19iS52wcO1TzRjDSUD0gToJlVpM
         RJZXvZLAi3aQCJDFn6UPkSZMTFMA19DQhzVyCHaEm7JgvUde4ycSaDO6Z2EBOUE/wnK6
         ygEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626525; x=1797231325;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pyY6kcz3KSEy+/6cj0u5YAL+PYDPTh9jA0u1SWMzgaM=;
        b=jOvkkj4BOtJRnD+pO++EvL2azNFu2ORP2ICRuB7gEbuOWVshJI0EdcKdlVANiQhFmm
         9MXdbwOL6pnYl0bY5q99iJvkv9gFDdI7v7Ntq6nvuMAK/5C0rlq+RbDaYB0wk1AuvalT
         R9IWugug0izUmYLqmR2yV+GHkldgjar2hy/A2R23SILT/Ba2qc57P8mGrMMjfbeatM8y
         rm4n8BniBy+Cmu2bhL8s10SoliH+Urim89PRufZ5Iu3r/YUlcKPEsJ9ehnWSobx9C+Ov
         gYSWyWUJ0T8iQjaPV760BKX2aO6HBlhcvQmmJzhPLj+18kueaJu3FL1eDYLIUTtDfzHZ
         dHBQ==
X-Forwarded-Encrypted: i=1; AL+hErFXlgjjn2vyumJlUXAWTc4qYgLr54ojGBAZ7hiPQfta8fvjyKpQwweuQHSEQYM55kVW/UdCMFHNN6hALHg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHc3zDQdY+utQ9vXQQ8DtqyPyhOD0hfp82ljmdbF296J/iiy7kM
	Jl7VoKqCayyN6WEFY6ii5peh0lqias34GJb0G9lq9N2GW40L7VIOdwaH
X-Gm-Gg: AZFdTZd9MWovYpXKN/46G78OdrZvdveie7q4jCeug33lYYvdPmABrIYNAy5YpOo/hKx
	QchgjOeltbCnu/YH+jYZ61sjaanzMgrVRHRYHS8TsGMDnpYRJ0aUxG8TETycQw961r2wsMm8hPD
	zP+lU9Mw1mehTujIoqAEW8fBIRGQ4qVvwr2OqHQkK3od9bG8XyTBWc+BBySLPJOa6bTdkPyETcy
	30BwwWMiQtnCFBLCH/Aalg32ewdGaByMiAx9gLII9IIcQGjBTcLLLEu9lMinrAah9bx4i/5TAJJ
	gV/Wr+7poIqoPgCDo+E5nrUO0fSPAr9rPXWEhJT+4S19x+TgC6SKuo1UOz4j93Kd4I3D+g/Z4/x
	mgHK06OluisG2GhKz+4/e0ZO7e70dfO/u8zu3GAMblNrHUT4fAJmJMEZQHuDemC1gh2HUFnDu2o
	7WfWnZQb3vV4IQ0at6iySuxXmhI7JaBb1kc5/4F5FdP44OUmFZO3pGbdTztlZlLOijFRFzN/3j7
	89a+Fss5cXj0VTVmG3WwhAIEvX0glOl76XvDdqirN9TKMRvcAokwS8+9FjzexxhNvdCaGg+XgLd
	pc2KCvk3Emo8Z4OvU4SZS9bb9jTQrLOTcfb3alQW0K8+U0BCnRFHXZMBI3ATnFygLd2nfAsL00b
	66B9megEqJ+9QnVX1HhYJ5r92pDFD
X-Received: by 2002:a05:7300:81:b0:386:b4f1:dab0 with SMTP id 5a478bee46e88-38742bbf464mr11930948eec.1.1796626525094;
        Sun, 06 Dec 2026 22:55:25 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm64574029eec.18.2026.12.06.22.55.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:55:24 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] KVM: nVMX: Check the event injected into the HLT state on nested VM-Enter
Date: Mon,  7 Dec 2026 06:55:21 +0000
Message-ID: <20261207065521.3639968-1-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207063522.3605425-4-youzih27@gmail.com>
References: <20261207063522.3605425-4-youzih27@gmail.com>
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

Right. sync_vmcs02_to_vmcs12() derives guest_activity_state from
vcpu->arch.mp_state, because KVM emulates the HLT state of L2 and never
loads it into vmcs02. I will fix the comment and the changelog in v3,
together with any other review comments.

Thanks,
Zihui
