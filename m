Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798270559;
	b=Yo+wFQLy2+GGskfaKLNwB3WCnHSQUnrEltfJYdOUWirUf/RVFIaZ379/BN+tO5mQB3vN
	 QuKnAG2tDe7UAVuh7xOQR9b4qHawbq+72PWJzW4QFiQq8c076yJul3Vm6QPaduao+n96M
	 KYeVqeyhcx6lgwBX1VnmATx1AxHcxAUX4fIAKZ4VpIKYKAYe/BrzakN+OwLPF2FGHwXLi
	 JfO7mihJNVlTGuAVdBJ6A1K3mJvUV6p4Vuisis9HoNmPBrD211iKdwM6jf9AMPWHlbiyS
	 WCAPyKv0+Q74uFe2Ol0I+lsPDaiUQHZcTTjcRNtQkbo0C0IjTjs8wuJtftTRXLc2+KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798270559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kZBI0CWMsGM3TyRpfKaAFFavu/Sb9YQSTLpwthdVXKk=;
	b=wrpASE7GckMn3oz877XkG60GzjjAEul44otq/pOBevOh1uZaYQjFVWyBTygw2Ps1QIRu
	 r9Fj2N82EAJ0GtLCGVbR+0BxaHdsZUMER9iSok9Yue/J4uVgB0Ji9sEH6OX0GwMC2qjwM
	 laDmAz89SsOO0XeB5HXQPE0wkDKuGbK6JWnQ7bVSdXj7fpecr1wDWmzBv0b+5ZtL5Mgly
	 51MRXq9MXnZj+hJq0mRJCFQOuH2Gy3kgpy1o2LFWG+Y7BVfYx6bpBpQguLv5CNfSoFDJC
	 hLjo51ZKJ8r/Rs5+kqvMWlxX9HZroKwAfU6I/i+IFZzWGdlMhW3NkK/4pCVSNjEKtVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MPqhj7q3;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C281F606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 07:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C281F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MPqhj7q3
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso2459714b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270558; x=1798875358; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kZBI0CWMsGM3TyRpfKaAFFavu/Sb9YQSTLpwthdVXKk=;
        b=MPqhj7q309nFGuOy8QZINXw4qfWMlHOztEP0DFobkkHei+ztWUvstwYAz2oX7zHrDN
         UzMODZkwLB368Pgi6j4gIQ65mz7mdmJz3H9qq3sUf2apGUxx9GD5pxxGKpcNGExfsC2O
         r7wlmei8aiDejfhPlf0U3bP+FJ5k+wnaj4aXv3Bfp9lFnb7ELJy/Em9pKxcd2+IPJVu9
         IaMYW0EA8I8ElvJFGhuIPYAjNh7GWvLCXvFn/rGAkPEor962imLdNSGyug6RJfYyYVNv
         IVz6RfUglSQpWhr4aALkLRIsXoPxeeJY3u4baPj6a26X8PcjN9Fl0vUK26PpnBssPzhh
         1YFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270558; x=1798875358;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kZBI0CWMsGM3TyRpfKaAFFavu/Sb9YQSTLpwthdVXKk=;
        b=tjKZ272M8T3wFy3cdd3xqMY/s2EjYVqZnHkqkNM9HzM9+v4jmwika7hltaWP7ZUEmZ
         8vvj8KBQ6wUJLUxGPTs6tjnprRCMc5kML0jXycvlyAmqp0c9tMP/HrRQvZl5RbhYW83j
         /U96BSKUP4oFLsmWBG0BCffCJV383zU0wlqrAvo0bzdVsAOBbWDpovV02Png2asm/LCF
         WouHmbXPh/L9B2FZGzqoRNIih+xAvWXrMXBdSBOiOyMAz+GqFUBU0ZyvY3Q2kWeo+sHq
         1o4lNr466SUFrzAODeIlXf6myVTa+lBRtSAZpMu1jvSpLEyGV58qWA3tFe50biU/aNaS
         zOqw==
X-Forwarded-Encrypted: i=1; AL+hErHyy6J2FUj7FDNblsS2nYNZrD/gFszJXg3sdpsJb3ANX53/p01aFr4pAqlwDjWO/5dBeYfAj/xKMF8Z5W0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwvffe/RF0wnmrVx2yU11frjkL8iP+mk/dGX74S0c1m5+4xYv2
	n2MAokgcOzkmAXOlvpd6kJXiyxfwhmyNvXrKK2efypflXypBa+Sb6rgq
X-Gm-Gg: AZFdTZfCEV4y4bDPCPT7s2SVvxK/L23+8p221hoMmGPsMt4TDewXhwGbrS7tGisQOtU
	7ztIyGhTyNKnkfvKOlSwUxtAAlc2TVrCZPg0N1YtzCQR+EPSgo7vmRGmxGeLjouGD9U+ObcYn2j
	QzKPYNUqS8gc/dEoWwGzQo8j8dqt0dgkUjUiHPCN/W/CLYP1ncJE5Un48MHJlp9CHyTKL9bzB0d
	3UteJzMmgBTOiqTPwjUDRsFTZUNRxN8ICZW5NYJLF4zvzlR+FVHVPHQDPiIm0ZcHoAHKdzT4e0V
	Qk3eETlBxabKgfTEs5yu8QAKHKJzDsSiHhxb2mrDwh3CUwSlEiVz2plPpNngy+HpZ9aG2fY4yDk
	Ozjw79PAGdB3eM55GGM6E0ydqoivAoRmmDa6rQdVegBV2hs/44wVUy0iVRt5W28xqZeY9nshky+
	rk5X6eG544TiNV0bZ6L6RrlgIkF/yjXOIZJ7yeWr6IA5yLFfwoWO/qenTgdvYtOORO8mJr7Uhlx
	tDvDLmNNatKh6I8aq0QQjULp8GK30Cxj3TocwnjcwOt5YAXCwiXIEd1cU2rpZcpdxnzHWzCBjwA
	yc/sbsmFL7NQ4odeYv6/DbZUXsYh74zqA6jZ4pI/yk4hmCGbeeCaowlPd2TqmyAcl9fw7RNj9c3
	2
X-Received: by 2002:aa7:9319:0:b0:8f2:380a:6bf3 with SMTP id d2e1a72fcca58-8f274d98c90mr8458391b3a.6.1798270558018;
        Fri, 25 Dec 2026 23:35:58 -0800 (PST)
Received: from localhost.localdomain ([101.97.81.238])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm15953401b3a.20.2026.12.25.23.35.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 23:35:57 -0800 (PST)
From: Ximing Zhang <xzhangjr@gmail.com>
To: Aveline Noir <jm5905938@gmail.com>,
	=?UTF-8?q?Asaf=20Nuri=20Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] MAINTAINERS: Add Ximing Zhang as a coretemp reviewer
Date: Sat, 26 Dec 2026 15:35:47 +0800
Message-ID: <20261226073547.11679-1-xzhangjr@gmail.com>
X-Mailer: git-send-email 2.55.0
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

MAINTAINERS has no designated reviewer for coretemp. I fixed the
driver's handling of isolated SMT siblings and reviewed and tested
the patch documenting its sysfs numbering and labels.

Add me as a reviewer. I can review CPU hotplug and isolation changes
and test sensor removal and recovery on my Core i7-10510U.

Signed-off-by: Ximing Zhang <xzhangjr@gmail.com>
---
Coretemp patches

Fix documentation wording
https://git.kernel.org/linus/bf74d14fba4d308d86ac42093e8d75ea7674d620

Clarify attr_size comment
https://git.kernel.org/linus/6a9ad0ac9bd6f4234f5e468850e9f1e26707e37a

Fix handling of isolated SMT siblings
https://git.kernel.org/linus/37c1974a0ec4ec4624a270291a179c53f8f4fbca

Fix handling of isolated SMT siblings (6.6.y backport)
https://git.kernel.org/stable/c/abb28e7908b15cb903804668e81d990aee290b85

Review and testing

coretemp: Document sysfs numbering and label meaning (reviewed, tested)
https://lore.kernel.org/linux-hwmon/20261018163654.45358-1-xzhangjr@gmail.com/
https://git.kernel.org/linus/8e9bd28236e633238a7773c9dd809bd87a4db1c2

ACPI processor thermal: Recompute the frequency cap when boost changes (tested)
https://lore.kernel.org/linux-pm/20261108071225.54656-1-xzhangjr@gmail.com/

intel_pstate: Refresh cpuinfo.max_freq when a CPU goes online (reported, tested)
https://lore.kernel.org/linux-pm/20261115085234.40661-1-xzhangjr@gmail.com/
https://git.kernel.org/linus/a636989f93b4f70df0e44dd3025ba13c05266053

 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6899,6 +6899,7 @@
 CORETEMP HARDWARE MONITORING DRIVER
 M:	Aveline Noir <jm5905938@gmail.com>
 M:	Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
+R:	Ximing Zhang <xzhangjr@gmail.com>
 L:	linux-hwmon@vger.kernel.org
 S:	Maintained
 F:	Documentation/hwmon/coretemp.rst
