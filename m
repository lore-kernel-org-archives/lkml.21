Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003594;
	b=nMdX2837/BaoHWv4i0QDava2B4A/Tkep8cOkfMWmiBks0gR9qTDoTB4ZSyr3gfYChGCc
	 t0YiAOMB1OrHQWgKjI4hGqKBmPUxvAtvp0SBN8oqxIRGuSb+fdj/KhPuFya4NAt2/szvr
	 C/l1Ib2um2EuJzMmNAbgzX2ZsFKrFcMbJRajiKWNH7jPQaaRgtPqNY0ZuIsSpdTR9NAbX
	 2XeB0k6grrGrtiHlPFrVZH9kR3dSDo5cmKax2qxAIt4sV9BNhROAxLJpUG9REBLzI15xf
	 NPfEpeaal5w2dOLQVr93JYmiCMlJ7pr3Yh2tenUfpfVPsjvx9gdSJVAqIRJaukkM57w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Kjiv5Tsne4K5HouEGWLBjkw20ErRpC3aNG2IMgBPY9g=;
	b=lsTaqGuzacURWv4NReSNYArCbWXwVJoeyks/nf7Da9zuKi2DnsQ5/qdO5jLGF0opbRB8
	 YdSpgjsxsADXSQIEA0JD3HKlLfyQwLMHotmwDnRX2HH1VDh86rQoeBaZy00cZd7leVUR6
	 dlIo0UeIO9zCrNTshfRf684EhfpxeyfJjOr9E8CXwE3SeXofPmthUgkcoiFHF5d9TINJt
	 SSpYeq13dZz6Wb4nK5iVmjSqTlWJirp6fy3vEax3QjF2EvpOnpQy8ROYBABNcs2hbqCVT
	 XDf3S6SsZVWDFCgrfPej6u4NwLZb27j/6UZN9nuZZVl2eiTOrfywdZau6cvcyZz5dJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PHi+YeIP;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 571EE606A339
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 571EE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PHi+YeIP
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f24b84d7f3so1213845b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798003594; x=1798608394; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kjiv5Tsne4K5HouEGWLBjkw20ErRpC3aNG2IMgBPY9g=;
        b=PHi+YeIPBI4ZAWIEwoSYnZPZvq/O5Se5V485rNfIqq+Xhcmk16ywfGObGLmPuFIA5s
         yhA1Khvm9XewqApBs+G8B6YriwF/mV4ewplirkYPOnTb4GlIgjmDzHvQfdreLTyiHCCp
         A4Is1o5pYueEyv34nCj5RLwU+b3gx8A7riT7XdezYeYwOJXLmzCH+919LhgoDZx8RXzM
         dnfdCPHNbcw/5wU38xLWiqg+fNu+R2rmBoUWXEh7NOYyL5zb8CAvx9GCmJkrrhYwRMxc
         +qGp97lSmXxL5mm611XNNDCWsqXyiT+6prGR53/zhOEB2ylhjAO6FO70gAdZNIB7a13p
         f3cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798003594; x=1798608394;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kjiv5Tsne4K5HouEGWLBjkw20ErRpC3aNG2IMgBPY9g=;
        b=vlLRSuqJ+JDyNIxWx2quxt9HYtwIIp4PWuKYMjDCIRldOHTGdBnZtlD+JerlhMIz4f
         F8eYcdz16lxMK3N7Sl9FWT0DgmJaauCBamVguUs3xEfg2XpwZilB5VQ5xyPiFV2UvIT/
         jComSl9Uq2lvTkTaF4GKtfRqqKlhauPUMlF9FJor1ud0VOkVKb6+wqJG8dlcejdrYthM
         m6J9HxGMS96B6cbTZgXtp3qalU6c+FByYuiTXRXC0ec5oFmP4SXL9TRPIfLl1MKQA6wg
         vk0D6d0y7D2HhG/2LycD9oXJjnMk8ACdE52KRjiX5x5O/aor26SEgN/2f5Sh3Vd1LzYj
         XJrQ==
X-Forwarded-Encrypted: i=1; AL+hErHBy0rMP+jQ6KDW8yEa7SYQ3vYbT+ubAGBRvNu1ZsTLkZG6UQ5FIB2xEd7p2tH9QWCP4f8EC9nWWh0WrZc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFstdwHgqq6ablhUcFaWcaQN7ZcVQJjgqIjAHh3pJm1OI2y8PAR
	e/GuBH4/2/IAe/00Nv+DXZcN7v2I7764nhjESFn+L83T3zZLU01WCOqKCcyHiI+NVD48ixH6V+j
	wLFH5lY97sfOm0ZChPwteqkjMUCkQ/JigrA==
X-Received: from pfbfn23.prod.google.com ([2002:a05:6a00:2fd7:b0:8a0:70d8:a2ef])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:801a:b0:8e0:b496:640e with SMTP id d2e1a72fcca58-8f274da37d3mr3827560b3a.15.1798003593335;
 Tue, 22 Dec 2026 21:26:33 -0800 (PST)
Date: Wed, 23 Dec 2026 05:26:29 +0000
In-Reply-To: <cover.1798003391.git.rathodpriyank@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1798003391.git.rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <2a6b98fae91758d2166071076eda8975b45a4f0d.1798003391.git.rathodpriyank@google.com>
Subject: [PATCH v2 1/7] PCI: Stop extended capability scan on error response
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>, Lukas Wunner <lukas@wunner.de>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When a PCIe device is inaccessible and returns 0xffffffff with
PCIBIOS_SUCCESSFUL, PCI_FIND_NEXT_EXT_CAP() extracts next-offset 0xffc
and re-reads it for all 480 iterations of __ttl. If each read stalls
until Completion Timeout, this causes soft lockups and RCU stalls
(holding pci_lock with interrupts disabled per access when
!CONFIG_PCI_LOCKLESS_CONFIG).

Break out of PCI_FIND_NEXT_EXT_CAP() on PCI_POSSIBLE_ERROR(__header),
matching PCI_FIND_NEXT_CAP() and pci_cfg_space_size_ext().

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pci.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 063fd30c93f4..9336730dee91 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -215,7 +215,7 @@ int pcie_capability_user_read_dword(struct pci_dev *dev, int pos, u32 *val);
 		if (__ret != PCIBIOS_SUCCESSFUL)			\
 			break;						\
 									\
-		if (__header == 0)					\
+		if (__header == 0 || PCI_POSSIBLE_ERROR(__header))	\
 			break;						\
 									\
 		if (PCI_EXT_CAP_ID(__header) == (cap) && __pos != start) {\
-- 
2.98.0.rc2.307.g244b56dba8-goog

