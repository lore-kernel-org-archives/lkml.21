Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795653;
	b=yX33YcgBUrojSJ1jgHnzabG70HdYV1nEOjQ0pbW+7PJ9CNd13vFsbiwmZE1XJbFCPqRN
	 CPSx8Sa3fJ07TPJvF20G3ifEXsObYSQ5QTr3DXdMTCAQFJFonRICkklvEc44xZq580EJN
	 tUpb1ooF3r0BNEKlT7qmL79rtoA1xgKuuMRhJscJbDPqIoOEfnmmwdAv/0X8h7v3mesk9
	 jRqYsmwDnMMaEWMWyzf1ujmS+wo3JNPvK71ofVY/+HmZYyBoQt7c8dvp/Df6e4ilJZtRC
	 dGxp9v2gIPmUOK9FiWUlUHvcE2FpKq007EQPk5daoEiddWSZOwLuIe71ADPV/otNjiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jwY4upqZtJeExt8RkrAg+erSIin36vLTBcn6Nr5dI9M=;
	b=jL03jjbFshbRGtRpMFH3OOUaEfd3cPImKPrPEsQnFXSycLUHGCWIO1Dde0CiBUm/yev4
	 h8fwW5FRVjlYhe8sHRQOEOo4R6Th3VGeohgY9y8/Nyguqz3C7Wkya1eK46CFsMTxUJ7Lf
	 d4aMlaW7sw1dBOWnFoZnpq0XH8tTcSbHGpi/J2GUwXg9fG/n9Wo68X6cgPo1JQ/NHWpcv
	 xm9IaPQ+2eJNOXEusPQq2Qex2vxW2HhFbTlk65NlHGWDB4VeqzKc3ZZsRfaIF/1hYzp8E
	 odwdueK54SpRFtu/CSo3puMNxWUczbsPYzGq/J14TOsHtIzjn87UCFhf0rizC0Er93w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jau0QttW;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96423606A334
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96423606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jau0QttW
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-953d77ea9dcso42879285a.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795651; x=1798400451; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jwY4upqZtJeExt8RkrAg+erSIin36vLTBcn6Nr5dI9M=;
        b=Jau0QttWOBBv9Q0Pfhf5zDJu+iePeYbM1U4Ms5rLy0Go8WraYqwZm60T9CJDVfOvQw
         JDKFjk/GpUtVPNUI6Yy9KBIcNuq8MPbpjxkDS4cDwraqDQMPIbXtf1w8JfQyl8nLVvsv
         VoGPXsGXlhfqm4H5KSuOTRDd8PLUKH7yn1gxsZVcKEfek83pWaeQUMK48vyRUs9xTjSz
         QZcbJAMgrSY0zzi/WPCiHRsvyD3LhuiGM5GUs2YgbX4Ck3nROws9eTfqzeegAa/5t2LW
         4xytW+Z0nb6l2da0Sgn70A4k4z+WgBj3w61bQxj89q2Uy6v6uX6gVOlgenxxXROCTZBc
         GQVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795651; x=1798400451;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jwY4upqZtJeExt8RkrAg+erSIin36vLTBcn6Nr5dI9M=;
        b=z9jgVRSN5qWNmnr4ZzHmSkVEu4ABRGt3Y8CUMWOy2qA8Qsi29Z0aKPiN3R/t6PpNzb
         v7ipPLhnWS4bUvy9Qjt0ZbofqKeaXjAnf6taO//K9eiwmAf2h/Jbs9Ah5qx9gGXKJtZP
         yxoC6sVrthPdONdbNjkJTT9/x+C9ZxEUFK6SNeFud2dvUTfT3cIzsI6yaXKccfhML6ym
         bD/RctxP6hrwZ2rtV7gOvg6N4U9m/996PlxNO7OEklinkXNufHVIRNqrc+D6Fm75Nr/V
         wDpf0L/LmOmPVVXXXCTESjYt0sP7B42epKGLI3N5GLeb2yd0sbDW6PO/AfxR2NzHBe9E
         16Rg==
X-Gm-Message-State: AB4q+uEMGIa6wO/Taxpo+sP8Z5Ifi3dBdPvEeXmRcWXfM2wEJM85LUad
	90ZDVDdu33VgAcy57rthHAyRb6vI2wbD/bu0qjycSQ99Eeg32GExCwmP
X-Gm-Gg: AZFdTZcf/OZj5UyFQeOGxFBck+Yehl10CBOxT6rmgg5NAySQQaJEeHSxR3IPuZD3TjL
	JjKMlBYa3EYQzDgYyz8ZDKAzONPcti14UFUQFHd2X9tJWYffMgyS7shukJskTDlJCtIz+WVM50t
	cjbX2eKPGO/Mf+1NTgz1UgjIWuyFG25GiFvNbkzZ+tFRvS8VOrHZwgr3/RFKcONkKOMIal0oYT4
	67ZFFCYVKQ6rbW8tVbpQ3EWYYbNOBl42sLItOoRCaImRGeu1XH3VqEw0EXPWubQ5xefmes8BV+s
	e7AdnxzrcJrNvLQu/ZnyH1JOxlyjugZ+rYNiYbZww/1QI1KGS9C9VPA45AN8JBTluCu0oN0t0v2
	f1AUdDSG0+qteXXqvbOmLEzFelsC3u0X6FLB3q0QQiKmEYxaPkk2at35FXWqz7MpUhLl2jk59Uo
	/TIkrnzVysHsoHry6vtXhL5E7/iysnuDjVU3ypR4NUd/aL5hNNqoXG3aSm/zBTQYxxaAncTIf+Y
	baM5s9DH9q45wcIaQKR/ZHde8jFompDRXwOy4KFDMkTeZbWndB9uP5jvv0n2zNVXkJcDcTdEgqo
	8uwmFexASECk/3sABlbJoCma9UEWzAkQ86Ay7FBg8lpvRCksbuMvPAQ2hnKD62rJGMS1DOwWAA+
	zbo4hMJU9oOQFMwNjgiMSmgV5Ew==
X-Received: by 2002:a05:620a:2309:20b0:949:ba11:9612 with SMTP id af79cd13be357-951ddf94b57mr665546485a.69.1797795651661;
        Sun, 20 Dec 2026 11:40:51 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-952e6bdbbe0sm248735085a.7.2026.12.20.11.40.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:40:51 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v3 3/4] KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
Date: Sun, 20 Dec 2026 22:40:37 +0300
Message-ID: <20261220194038.58967-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220194038.58967-1-ndokutovich@gmail.com>
References: <20261220194038.58967-1-ndokutovich@gmail.com>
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

svm_check_emulate_instruction() tests SVM_EXITINTINFO_TYPE_MASK to detect
event vectoring, but an external interrupt has type 0, so a #NPF while
delivering an external interrupt is misclassified as non-vectoring and
emulation proceeds.  Test SVM_EXITINTINFO_VALID instead, matching VMX's
use of VECTORING_INFO_VALID_MASK.

Note: on trees that contain
commit 01cde4eaaeca ("KVM: SVM: Add support for expedited writes to the fast MMIO bus"),
apply "KVM: SVM: Report event vectoring error on NPF" first.  Without that
fix, the newly detected vectoring return would hit the old early return 1
in npf_interception().  Trees without that commit (e.g. 6.18.y) can
take this patch alone.

Fixes: 7bd7ff99110a ("KVM: SVM: Handle event vectoring error in check_emulate_instruction()")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index be43c6ece2c8..2f8eb10889a7 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -5296,7 +5296,7 @@ static int svm_check_emulate_instruction(struct kvm_vcpu *vcpu, int emul_type,
 	u64 error_code;
 
 	/* Check that emulation is possible during event vectoring */
-	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_TYPE_MASK) &&
+	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_VALID) &&
 	    !kvm_can_emulate_event_vectoring(emul_type))
 		return X86EMUL_UNHANDLEABLE_VECTORING;
 
-- 
2.43.0

