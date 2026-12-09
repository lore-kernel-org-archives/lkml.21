Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807466;
	b=yiD4l04l1EB1ua9u4dgRcw+uxsgpn2e0P0sq+Zeg41JNP+xrtOp44jYxJvxVDq0pMlaR
	 X8NfgF+SGKdkpkv8Ewv9j4z1M/cqFAA1xGJwsOY79QUvYy/YJMLqyOprlo6tRbo0oE8RD
	 fPrY9ClHOfGdPXa5gtWjAcqPLS0b8F5DmTHAR3jMwC3gokTGq0ZdtqDcbW+aEOtXyOQps
	 LT2GSSgbORxHBzlWH3p2Egv/f0U5zqQ0hztaFI9VgmvqChckGorVlGQVFwFMCUrLKroCC
	 cYzu6eICHZZT66YMalp4g+pu+7Q3v6qD2UqafWr44HO6dPEs8mo4xwykpuoxAe5RtIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yYIjyygIY/QwpAXQkMexRPNEZ+UwuDW/92GJAz+Vno0=;
	b=fhd8EP1RnNhZ/moK6XnLt5yPfqForZoZFedQifE5SISIKRFIlAQlsi/r7/uhV0XTH78o
	 B22yPdAnTgXn8g/u9EOoAdd+oQWZBqu6pp2tk1GshPETCDsAsqvSfwM07EfYFlxROOdD/
	 EQXI71LsNygeOUbqDM2tL4gm8VZluhv2Y3LhjdFsaLTJaBEJgveJ+0K+kEC0lMj8asBb/
	 OWhbHVl55jaxEceE8xC/ZLUmWPBZvbbB2sRKcfGX+Wp+yJIAbjMtblryD2+xhvD/xrhHl
	 yYBR8hUNGIWwKM3moCbMa5yGUyz3ecHKUCen1b54RY41DCgSn0gBIbWBhgQVppEo2sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yzoBM1Sm;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E42606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95E42606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yzoBM1Sm
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38190551625so1062450eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807465; x=1797412265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yYIjyygIY/QwpAXQkMexRPNEZ+UwuDW/92GJAz+Vno0=;
        b=yzoBM1SmT33HzYKhlPIFIzjusBtWYQPa5WY/UQJ2rXkFWn02SSEKgXDJ7O5euOleKz
         HTAJHKYNYsq7HVdWB+wYuChQ3WOMGBkH276XCngxAGE2z8C9Zg1aYDOhgAi85RIypdSQ
         GUH4NkB+3gVG3NQRypzzg88Alk62fOWhLJVJdCI+FarArpZRz4+Msnurhp51f/hME3ue
         DXTDF+wGY9QmihEme+JbZpi+nBYCpXELRBkJUTVhRVe+HxHeMw0+2kjIVZTxKLZ8L4XA
         WHJPbaFM6a5/4hPJxNfprXZRGZQmXfkqIVzxdc+LT/3p8EH7GEtq8kS+/mBHxkePuCmh
         Ps5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807465; x=1797412265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yYIjyygIY/QwpAXQkMexRPNEZ+UwuDW/92GJAz+Vno0=;
        b=BmnlL/lF7sD2DSpSIPg06wxe45ubIR/aSmubeKY+A+14K6DtOKFh0HIUiqYstJfJy4
         Kfl6nXTiy+fkLFhfwuajE04MwUYszG2jHxjfCV0q5ykuppYYU8rM3w7h7KBRIT7hs4A6
         xBkXPWtG1GLujQvbu/2/01f2PdNua5QiwgSCQj2VjnnQTPOfaHha3Hyovu+yDSaKfqWv
         u+XpBuHbH32FHXJMywE+e4vGEmwB7e1ZOKMAUvkMDOvn2nwDLQ3BYTBhFuFJr3U7m8/t
         YlZAL4XTiE24IoFqZfDOKxCWUyi1ERcuko1pXQq/xtpFe+uTYtO0WGkU10SL+PEWwflc
         MM9Q==
X-Forwarded-Encrypted: i=1; AL+hErEHl7iaoqp+be5/ZgMSMs33YtugtGC93robBOwKDwOLGKiS7FCkvUDZtop8sc7mzLNJxzt/XHXF6hATIug=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJGRwNVe4BqE+UNV8y4l/rFbCz8aNqacupRcZrTGX5l1MfJLwj
	CbpvXRePqR7DzN33SI+5gU+wFx1MoNBnOFA86sokv6d3WH3+3xNHQeH4
X-Gm-Gg: AZFdTZdKQp/Bvk/uaMEk2Ujed4JfpOBBjLyZL067cnE274bYnKVLBA1lqTmXhkTwjwv
	I6Y/EwhCbANAsQ8FEutIGTXjzl+1EaWkofce30dfg0tjjObN4HgOOHKmtnQEXPVEiAD920f7l4C
	ANO3E4HQoggyry/zvvsw+gcaWkbJ7Tg19sopMGcx7qbHckmJkPpn5hnZ0xvnRaSPJzct5DeoUBX
	S3gWkNqY9fAZz4dLqKlaQ8/emPbCZ/Gxmn6rNmVxeR67flH1dbM7VoxchUpuGr3uJispf25CfHn
	Hwa31jdxiytubscQ0hZ2taHzpBHA5/RpAdeqvfQMH2NlbEpS9GnLt7Tq4BRIxOYreCC+eF4LYCy
	88HVpXvzYitsuSkePCubPv7gzIkYr272pB4QnkWmefLgfMidqJUj5DUkVlPpbboVlftcCjXqYac
	lWBD8creAFgWm6gE7LXnj3XRF1TC71I/lxU4QviF6cvXz40oOWFzM/fs76S6UP2vRMWPqL0X3mY
	qVCJHXCLgBkLYED74foaji4eKujaKvSIA1txXWIuG+9JWFdsG+sj0TNVtU1KpZv7XI2nBAs8Dym
	RhVBX66GE0UEapUhqbqTK/1Xl0qviBmj+yDxWnxHFg==
X-Received: by 2002:a05:7301:1929:b0:389:a95f:28ed with SMTP id 5a478bee46e88-389bc560537mr2045288eec.11.1796807464722;
        Wed, 09 Dec 2026 01:11:04 -0800 (PST)
Received: from 10-86-26-218.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm5920891eec.16.2026.12.09.01.11.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:11:04 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Gonda <pgonda@google.com>,
	Jing Zhang <jingzhangos@google.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] KVM: selftests: Close the SEV fd opened for each KVM_SEV_INIT2 ioctl
Date: Wed,  9 Dec 2026 14:38:58 +0530
Message-ID: <20261209090859.205245-3-gokul02k@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209090859.205245-1-gokul02k@gmail.com>
References: <20261209090859.205245-1-gokul02k@gmail.com>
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

__sev_ioctl() opens /dev/sev to fill in kvm_sev_cmd.sev_fd and then drops
the descriptor on the floor. open_sev_dev_path_or_exit() opens the device
afresh on every call, so the leak is one descriptor per ioctl, not one for
the test.

The test issues a lot of them. test_flags() runs 32 iterations and
test_features() runs 64, each for up to three VM types, so a machine that
supports SEV, SEV-ES and SEV-SNP gets through nearly three hundred calls.

Hold the descriptor in a local and close it once the ioctl is done. Every
other caller of open_sev_dev_path_or_exit() stores the fd in
vm->arch.sev_fd, which the previous patch makes kvm_vm_release() close;
this is the only caller that owns the fd itself.

Fixes: dfc083a181ba ("selftests: kvm: add tests for KVM_SEV_INIT2")
Signed-off-by: Gokul K <gokul02k@gmail.com>
---
 tools/testing/selftests/kvm/x86/sev_init2_tests.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/kvm/x86/sev_init2_tests.c b/tools/testing/selftests/kvm/x86/sev_init2_tests.c
index 87bff4fbb7ed..09c8d9620bd1 100644
--- a/tools/testing/selftests/kvm/x86/sev_init2_tests.c
+++ b/tools/testing/selftests/kvm/x86/sev_init2_tests.c
@@ -32,10 +32,11 @@ bool have_snp;
 
 static int __sev_ioctl(int vm_fd, int cmd_id, void *data)
 {
+	int sev_fd = open_sev_dev_path_or_exit();
 	struct kvm_sev_cmd cmd = {
 		.id = cmd_id,
 		.data = (u64)data,
-		.sev_fd = open_sev_dev_path_or_exit(),
+		.sev_fd = sev_fd,
 	};
 	int ret;
 
@@ -44,6 +45,8 @@ static int __sev_ioctl(int vm_fd, int cmd_id, void *data)
 		    "%d failed: fw error: %d\n",
 		    cmd_id, cmd.error);
 
+	kvm_free_fd(sev_fd);
+
 	return ret;
 }
 
-- 
2.54.0


