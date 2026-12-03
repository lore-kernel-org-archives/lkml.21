Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796276100;
	b=hGZlvWzK1ZnI+Hawg8ORF7xonqLBUaJGBpaGLpNZBNu7TRqaLmpGZ5hHTR0PnHEXinE2
	 rQJQTPdVd/Ymtng9NYvI6dRJ49i3diOhMc6qS5YtsMxgR02gw5Jxy+/RpeCLrucuTxeMY
	 5GacO9q9WKexpDx4S+IdTa9kjTwTBCE4rxOf8ZbTQS3RDobKhZDA85v42Muz3F9/hPpmA
	 TzqeKdwGh4kgtC5cU9yoTd8qyWRdwbAOOtDTIn3e4W77iSXKGK42kCQigg7E6wjBkuLc+
	 EtW+he4f39lO8CkBrAY4gR9yC7TXUFF+iOE6M7IeB5UhpDlPZ3i7EX14OuUnw4Ew/rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wz6mk7CfL1JUknw+i+RDzfuAKlsPPbbwGG34cSZv6Rs=;
	b=o00ZRUpM83kWRC2m3K8MxPVLA9VLUodMyGFA4Bx4RBz2HQooip65yNnU4MfRpwnrQxsJ
	 +ua2I89cGHiHGUNGbt0y19DrM0ehrW9i/ak1iqv+pSnEpaniSUMx382A6rXjhgt2X2FxB
	 4vi6zMuqmzzo+RkwY3RvkDDeC3wdThouzWKopYr0Dbxt+M9r98O8bLi+0N4leMj09eVgs
	 QrK6okTDivw4ixGloBGPeB0b87aHKURtCmyu/6ItYlmCYx+aBdvdouD44/iVSniFKl/Yv
	 tVsG/SWUEwld2LinYpm2WTM9MYJaqZLTX1wXz60yThPhf3xSg0A1zyUh2sFfUcAkp6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDbfD4oA;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E120B606A338
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 05:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E120B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDbfD4oA
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-386e226acaaso2230691eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 21:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796276098; x=1796880898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wz6mk7CfL1JUknw+i+RDzfuAKlsPPbbwGG34cSZv6Rs=;
        b=lDbfD4oAeZEvOUp3y0AFi8FX+htVN3vIO9MAARLFdB2ZQ3LiKajy8OrFcM9P858YSo
         Ui42yXxYzulBRjl2tB+KYfNE3Xw8j8gjJkXF8pCxoVslIm03tWleTw6gzXd/gVGpX7n/
         Cm5R2m2S4k8WEeGVOkj6MsZUvV5a9+CHXBNiwvK3CpwczsIzBeiCJOrdcsuO33Xj1sQ0
         Db417GtcV7uNh0KajXGwnbA21SfnaMtK4MuXxVx2bgPl5vQEqbfzcQQcZzjLqonilKjd
         yUVov3bPzX1Hn96FxNKvvBuLU5k9e1kzpuGtWu37GP20t2k1C7UwfeTuTe97C+CRmdqe
         Agyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796276098; x=1796880898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wz6mk7CfL1JUknw+i+RDzfuAKlsPPbbwGG34cSZv6Rs=;
        b=gp3YGHbkqlLn8TFb5Ky/xnhVnjIN5Ctbmtk43TU9vCFHk81NnrxRx+N2MsRDJ+H7Dy
         Vyjj4yTSa3I0PC4I382OFxUf26ae0jyFDKJ5ZaD1b5g+4kWeUbjcxKS7y3nJNK9cJyQS
         8UyxEDsuEWuy/KA0l/QPzaNrFKXAs/MkkGsVTQuIQ6V++mMJ4nJxH/8r0VwB5EhzZA5O
         MKYysRxE9ijPXSGeokJW7wffk0Kh2ubEBkejxYlAw/Z/yYQHa4VFRe84cpfp5ZPRti27
         9IL2+Q2ULYgYHyks8AAathmIh/5hH1aINOyvAamMCDwSqafBZkIqpXM5IvG0sk+/blVB
         BIBw==
X-Forwarded-Encrypted: i=1; AL+hErElbU25bw+kRs6XLxJLZbDi/LGL+XarfKsw+IPThq96Xmc3qAjfHe/1tgDNtT+vsk5eB4oySr1NtHaKvMM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1trLIa6pMSXR2pQthihHWcLOquNe59cE2k49X9P/1kzJ0DwPq
	MlvfRzbTMCXsJd4UDEg2P3D9abECrEWGpBhr5Vl1w+2o88ILig0Q+sl4gatwyikF5mmb0A==
X-Gm-Gg: AZFdTZf4GEi4nCpcNJ5NKHCV0aEH1NnvZbhqHC/2Xlpsy4rIXRZxakmkHa6bQXIK61F
	u1SHHReCAmltelyFWb2mEvFqcKdnGh7zfkHmH+I5kcZoSrFdTSv1dBym2PZR/jhEbMj+1E0oQmJ
	wP9d84XiC8j6MwF0TGnuQ7LYcJinAX8SX+f9t2CYVQHd1pQG72+oFWUEfbtEtQ9aypAGi9LB13H
	twgZzsuEzYTAlsunFRm1tMxi/kLenyssH3cGBwRdRvpywJJXOrk76f4gHsSA9wWEEDwYYM+zpig
	XiWDFrLxAv15f1mFlGPTkHEyWOqLetvw8qqkrd51lBGojuqr7I+yMV/7k9IeZTRNBmxx7zLA+Gv
	jRoyFeStPMI+Oe3zp2Q/2k/si2EyYJtytsQYp01iR2/tHWOuELDxZJuRVbS0zrCp5W3x/tIyHtX
	K2QdnrSqkvtdV8x0x95yqkKCppLFJLbV9A2m0PLsJMNQkmmt37O39LXhFX2WUIaDm87QLXFo/+e
	0osWHObgzvgQkZzLYf/QoRVPzgm2etuagMamBjTX15QVmq7lw6EfmDlvMqSAh4DVWwXN/qVOrNF
	Is3+9n+IwgubEqRYYXWeN/m9Ciw7JYXH3uvkj1JmeagpWnfp8nXNKZYwq9hqnJfmN+BUKSP2BQm
	pNn1Gkd7IkeOeoZvEyThRaO+mZZmb
X-Received: by 2002:a05:701b:2214:b0:1b5:cae0:473c with SMTP id a92af1059eb24-1b5cae047bfmr2080135c88.33.1796276097773;
        Wed, 02 Dec 2026 21:34:57 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm122877169c88.5.2026.12.02.21.34.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:34:57 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] KVM: nVMX: Reject nested VM-Enter to HLT with a non-zero SS.DPL
Date: Thu,  3 Dec 2026 05:34:47 +0000
Message-ID: <20261203053449.25917-3-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203053449.25917-1-youzih27@gmail.com>
References: <20261203053449.25917-1-youzih27@gmail.com>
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

SDM Vol. 3C 29.3.1.5: "The activity-state field must not indicate the
HLT state if the DPL (bits 6:5) in the access-rights field for SS is not
0."

nested_check_guest_non_reg_state() only checks the range of the
activity state. The hardware cannot catch this either, because KVM
emulates the HLT state of L2 and never loads vmcs12's activity state
into vmcs02, so L1 gets a successful VM-Enter where the architecture
requires a VM-Entry failure due to invalid guest state.

Fixes: 6dfacadd5858 ("KVM: nVMX: Add support for activity state HLT")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 arch/x86/kvm/vmx/nested.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index 92397516885d..82618f74d4ad 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3288,6 +3288,10 @@ static int nested_check_guest_non_reg_state(struct vmcs12 *vmcs12)
 	       vmcs12->guest_activity_state != GUEST_ACTIVITY_WAIT_SIPI))
 		return -EINVAL;
 
+	if (CC(vmcs12->guest_activity_state == GUEST_ACTIVITY_HLT &&
+	       VMX_AR_DPL(vmcs12->guest_ss_ar_bytes) != 0))
+		return -EINVAL;
+
 	return 0;
 }
 
-- 
2.43.0

