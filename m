Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828030;
	b=FVP1ysPok14a+s6B8wwNJR64RvHIT42CudumHnfOzqEzoSj+H8Wdw+AlKUZlqLWkxZB0
	 OciNiifX0OdwQ6GT7fAOWW1W+OtlscEl1pkTzcBc5/e4Jr/CjhFky0rp7t7nEOTLJL2A9
	 xajRUdKJ7sLTkf2eAy3kYqQuX0vSSC0bilhhC/u7deOc/TGO3oP+qWCbwkVDTqKwkrDlj
	 Xp9Fr5Fpz8P7Qozp+1tiGvKPRvvCYiEx0JP/FlWA0vUZRCvcl/fX4YtSoQH+Kf4z0BHtg
	 65KoGKqiUT+H9vW7GhdxhD17Ewh4Kqve4WBkvEmz/PwFrpgUmhpTYimlDLcPX36gvew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t5j6b4uCsnI75eFi9kcsFaJ/32oUrg0U7Xb+sTBanGA=;
	b=J/0qEVz8OHXwp3LdDSuvLkVEogGgtO6UJFiAVFXRrSquGWyflqcMAhbgKCrbEtjbPUJc
	 ByuH/TsOhIJZ60MtO//Qs26osQmjPZv1WEz2zmbqb9zXJINGCOfM9jCuM6Ll4xkS+ihto
	 ygVVCRfbnVTk3QDC7N6iUS20nd6FC9r2GZYg+oPuxpQ+HlJiTLt6xLahUqMfP22x/e2u6
	 oIsCZp+CgnbKiND10IROTgjeYC2t6XcgBu+M2Xx/+/ENSlfq11RhLJopMZgz7h+c3HNBx
	 VPjA4d79C2MVFBzzTqNlaHyjXJLyVACTCLrpGgUG0iroH6Gs0UpHMDjEhe/UgQjMEAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UlebZgrg;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC45560A3830
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC45560A3830
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UlebZgrg
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso1191954a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796828028; x=1797432828; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t5j6b4uCsnI75eFi9kcsFaJ/32oUrg0U7Xb+sTBanGA=;
        b=UlebZgrgwlxGUj9rOKqzcxT9dMyeQ05SXI40i+tOWyETCicNgHY9AeTlvfPml/QKRR
         HUKYUEo/3+r3/kgW46j+QQAXp0bpui3ifgdQDMyyTC6P8ElJ2osMS2z0tNNCUvLnpX1k
         6B81WCVJJ3FaBA593ecI29dOHrjAhVtq4cq3TcWs122Rps2MFtrFun12okyP4Bd7ZhJu
         K4vCxG1i6CKFS6eupCx95MfhZ/UzdlMd5qInS2Ic8N+bGHhcQ7pTymv775wCqlNVUdwz
         fSg96zYHDZainTylNlRa2+vPZmJZWgTGO4cd3ouwOYHSMjg2VVmL4NP0BfpJ6bjc/4PU
         CUGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828028; x=1797432828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t5j6b4uCsnI75eFi9kcsFaJ/32oUrg0U7Xb+sTBanGA=;
        b=oMvKVAZmcCKPtlJeVjSz+t96WuTvv/GDfESBMXcLDGlob0KbxAcoXpNwpuWUDokCUR
         MeNw0zEBiAasLaE/Ixmo4Wl9ASv96GoSBknNmByi+jyVijqGI1QnLLAH2d4XxB8zaVkE
         +4Hrdp2Ol5coBYSVkoAZEtHnVCdbC1hWwGITJQqXXEicPhD2kRLCCdIKJLnvjJP+HNRa
         +Ec4bAj56fdk7QKHz5i1FdVoi/vmEPCa9hoDES/r/FzYkG6KugfycdLO4TQOt6AeyAc4
         718DdDIvpTAkxuqoai/M/23uiZhc1i9dB50ZLzqpbwesL7h9cM5rb2ZfSqS5N/lfymas
         DAXg==
X-Forwarded-Encrypted: i=1; AL+hErFBCYsDHuGgc/IaEA23ITwDhwhyqULKfE6BQi0ZB6tBXBNOQhyXIwlV62A8GkjA7Wi2tGyanbKIkPptLDg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEw9G4tibg8zEDOcUBp6O3MQC4eeqmcrIPvFbNYe1uhjcymPgB2
	CPjdDuMHexWvn0UGnp1vdnPsPD8Q7QBPov3+sFmvrBaOgng9EW/or81qlbP3yivNQF0s
X-Gm-Gg: AZFdTZecMPjGpanKR+zuOmw2s9WbEzg3R68P1PztcZ6UXu+hQzliS4JAow6O3t8IK6K
	l7wkVXmoUtWoJe0Cq5UxwhY4n5RVxdAz6kx2kieeC7iPlHpoRNJCPUmKBqKfanRJWh/6cUmNj9s
	B0IXfVHC1Cvum8iQ9McxK/1eOHI16zce6OTvWeGOwW/wfJq4Kxm9t5maJLvnKhYcNOUr1sAeBO4
	tKAmme1EipOHbOkjglOzGZWetKoSlMo13WP2rd9As8vHWY4tZ/hPDOPziJjOAhjx0Rv18+qKUKv
	gTKH42taOmg9mNtZZA3EwQD7JUQ9GZA0WOyssLDWt/cmVNWJzOBdSIAiaH5CziF+0fjfbn1q9P+
	s3Cu4/qJMnLKeHEIN074dOytJi47R4oe9jtSut0m9Xtx7f1Zvh8saeB+PWBVv784NOUKYmEfaAl
	tGWVEhyoNZuFPsiZKtMpJVqNqytjJ0fvzJ8wnkiKDuSYH5xU/7fByMNm4ADIenmV/DXJRNB8dcl
	blgwXx0zvcpWdPCbXripOAWGrkqTbratX6er+QXKNdi7VFbKAPpsaecbGxMY+ZRDdFuYvag1S+s
	gVLmGnuMdXQqBkDfR0BInd132EuO49w0pw5WVqOz5pMn2GJpXz7SWAsqHB9fdUODzyUFDgSKuF6
	DnJgOA9jsy38m/kbLojt7uhMA
X-Received: by 2002:a05:6402:2747:b0:6bc:5f9e:cf0c with SMTP id 4fb4d7f45d1cf-6be65dfb3e5mr1783733a12.11.1796828028141;
        Wed, 09 Dec 2026 06:53:48 -0800 (PST)
Received: from alex-t14g7.localdomain (tmo-084-240.customers.d1-online.com. [80.187.84.240])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e25416sm780299a12.1.2026.12.09.06.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:47 -0800 (PST)
From: Alexander Mikhalitsyn <alex@amutable.com>
To: brauner@kernel.org
Cc: josef@toxicpanda.com,
	stgraber@stgraber.org,
	linux-fsdevel@vger.kernel.org,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Seth Forshee <sforshee@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Shuah Khan <shuah@kernel.org>,
	"Eric W. Biederman" <ebiederm@xmission.com>,
	Natasha Klaus <natalie.klaus@runtimeverification.com>,
	Serge Hallyn <serge@hallyn.com>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 2/3] fs: refuse IDs unmapped in the filesystem's user namespace on setattr
Date: Wed,  9 Dec 2026 15:52:02 +0100
Message-ID: <20261209145227.114323-3-alex@amutable.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209145227.114323-1-alex@amutable.com>
References: <20261209145227.114323-1-alex@amutable.com>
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

Since b27c82e12965, chown on a mount without an idmapping no longer
checks that the new ids are mapped in the filesystem's user namespace.
Check it again, as fsuidgid_has_mapping() does on creation.

Fixes: b27c82e12965 ("attr: port attribute changes to new types")
Signed-off-by: Alexander Mikhalitsyn <alex@amutable.com>
---
 include/linux/mnt_idmapping.h | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/include/linux/mnt_idmapping.h b/include/linux/mnt_idmapping.h
index 78eeef4c2996..3c9a8bb2943f 100644
--- a/include/linux/mnt_idmapping.h
+++ b/include/linux/mnt_idmapping.h
@@ -152,7 +152,13 @@ static inline bool vfsuid_has_fsmapping(const struct mnt_idmap *idmap,
 					struct user_namespace *fs_userns,
 					vfsuid_t vfsuid)
 {
-	return uid_valid(from_vfsuid(idmap, fs_userns, vfsuid));
+	kuid_t kuid = from_vfsuid(idmap, fs_userns, vfsuid);
+
+	/*
+	 * Without an idmapping, from_vfsuid() does not look at @fs_userns.
+	 * See also fsuidgid_has_mapping().
+	 */
+	return uid_valid(kuid) && kuid_has_mapping(fs_userns, kuid);
 }
 
 static inline bool vfsuid_has_mapping(struct user_namespace *userns,
@@ -190,7 +196,13 @@ static inline bool vfsgid_has_fsmapping(const struct mnt_idmap *idmap,
 					struct user_namespace *fs_userns,
 					vfsgid_t vfsgid)
 {
-	return gid_valid(from_vfsgid(idmap, fs_userns, vfsgid));
+	kgid_t kgid = from_vfsgid(idmap, fs_userns, vfsgid);
+
+	/*
+	 * Without an idmapping, from_vfsgid() does not look at @fs_userns.
+	 * See also fsuidgid_has_mapping().
+	 */
+	return gid_valid(kgid) && kgid_has_mapping(fs_userns, kgid);
 }
 
 static inline bool vfsgid_has_mapping(struct user_namespace *userns,
-- 
2.47.3

