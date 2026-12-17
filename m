Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527524;
	b=aJeBMxMvv852pLWFzLJJWZJKpuDUzkrhb5aCeLzrxwXPKfV91GsmeEdWJqX28JMM9j9E
	 e/7YQICLWJRvpuVDIEtW1oRdSWog4kb2P2NeF7aGGZR5IZqF9RBnQS0z4YeUtr3tIpIny
	 y3qRtiq9wRCEb3mu5nakNkeflS54sb/jsTCo1N+FdtV0seTY1y60XAdE/6uqpmvRixE/2
	 813EWtgX+q3JHW+ilv9PFKRDIOY6OjKkky+TcJ241v2g0dzqiIdfzHlYAQnYp0ZlZ00fo
	 8chNMBrBiES/VlgCY5ddLd2qro8xtO2eJljTEFYOQQj2DXOZK3KX6CkWBRZ4FGRxAKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Wd7bMT6fk7WCyq1GRjPWLX79/EihhMWsCAoRUfswi7Y=;
	b=tduv/Ccyo84WWLRY2OlJ7bH2He3XPaODSoxFyIv0YDXPoRuatRk4ddE5/KqB2TDoRdAS
	 XKZUjqjCaHqlCT88KKTnlWRpnUIAmUmhA6AEvE47xB7soS23Gjt6eZASi1jAc6oEdZg1g
	 JKZdz9c+YqzGE38uIAcAaV/GL6vZmMJnDnhzgx8GuvAUf8v2jiHxQBJjFG4LOK7IASN2O
	 sGBu16Q4p43cd0JSLz5JplAIHBuWNrz1Ces8IebnqnGpMihuySmhX27tSh+BfpjDQ8ebR
	 GZzMnC8Of7fMamJ8LNixGZqxUpPj7iSXdRumjZ+3wMkfATv/F1SxP3e7CdmIOBD4sjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o4lnRUL1;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C4D60A2620
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3C4D60A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o4lnRUL1
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso9738215e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527522; x=1798132322; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wd7bMT6fk7WCyq1GRjPWLX79/EihhMWsCAoRUfswi7Y=;
        b=o4lnRUL1WvFQ/DvhmX8wjuCJ/0U7vsw4Uil2ocAm/p81AdJIPt7VZW5ItC2Z7nML6D
         tbmM1B8dnfMjA/9cc96/+QfQzE4Fxbf93pbbIX7Poe7JxfiJPQlE1e1xDNLODnhDklry
         A7R0AdYuf3p83eotF4grQ5La6w+4FovbtELaPLvs00T1QmWGnt8XzXousZQ75TXAoLcy
         d+2fS9ASAFG+kol/ATKZ49HkfwFpzZfuf4CTJuwlij0NUBPOg/wr4oX5ueaE9OhxC+nC
         qC8LNBmOQbNnlOj/hOnGV8q/zIje2sA6C89eICP4nhWOt68Ni4U7QpX+v2aXA3SBffEa
         YjkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527522; x=1798132322;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wd7bMT6fk7WCyq1GRjPWLX79/EihhMWsCAoRUfswi7Y=;
        b=TEltcWUNOIBj2zcHH8y2EZpOdfGHmwiurk4HlDrsciYZfi/WEjZww+Q+TB7qWmK26W
         9FA1Ep8cmhWvArn2SzSNiGEA/YWxxMnmXVDBOMugHWRbBEDJbPNI5hotCcr6nmkTLwAm
         Q4wfEDuWkiqJ67YGZG14h72/bFsAdCp48QZ6xe0qLFxzjqb2CBzXowiyUAYlIDcLjRPu
         fpWdwNcAR7eNr8r4Qz0x1fI4pNtVSVz4LogxceoSq1lnGWGPZeWLSPDvxHwNjQPC0GaK
         ZTlHuNbWEJyba0q0p6PLiJgNE+8s7nnNzSUQwfhptZvfN8aUYp1DYegXOHa6SsvGBsor
         Dyfg==
X-Forwarded-Encrypted: i=1; AL+hErFA3CRfTAYY/HNhxzKIVVRkT7AHOTHOlbLTh/pvmruHZvjnqKDvVGZT0bHmICrX3jsAzcbLJqvxecjs93E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYNqXk9RcSogDgSzh3T4HSeuU5gTxfbONznHabUNQuExA3auc8
	omx3if5NsVnrmg7iDtBOGckuWLFAIKjVLloKxH42kT55Ht2IkEty7ySQfM/osQ==
X-Gm-Gg: AZFdTZdSnZCP5HfYk9nyAeg+zvNLsgQt7LdL/PnEGP8WMZTLxL00t5olybj57Q+emkt
	S1Mpa2iHFYutpSEoF58lZVUtq/CDvUCWvmR1VkHXtqOkC7HX7WZdGwIDc069VkJW8xqy4c+Mgg5
	wIRfloZHzvK2WjVV9TNzqBSX2XIbTLWni99oqnDOabHhb1PJM9GUxexB2sl/KEvcWbY6kf0w3X5
	EGq9jMOSzcFFza2ANks2EOAZqovdLLb0jEQhQxds3otSmyfRve5F1t+gFWLbFj0ho+EVu5+9oVR
	QnFWpwvEe72zd56qponH19VzKlxGoDfZ9h6TZ4YpXTrtCaAgwYH4K7lg74eiepj3Tu0iLuXsxgd
	CFFKy4J5HjzhuZihRY7XNsBz9qFIPW11GJWyOwJxZGao2A+V2aVrN0+M9ij2XyYzdDGpBuRLCbI
	e0wkvE18WeS1VsFEzLqcO0IENwl1OEU3uUaost9V+iu09RgOnx5Ho4KP21kPTXn+zFJwT3t0Xx1
	caHJXCUssjnce/0bJS7kWJzo9bjEe+pzQ2zQX36JvJnIkkxpxQkZcmcYTVh9gInjGDBJ4y7rq5Y
	8UW+wU6kJ1eDXpJZ3xqLlWvEn0r2sO0QFJ8DsyikNXMDqQjy7tGo4nABL3FoUlP3cGnN9HfArYI
	Ua10WJi/9L5Ar5ZATUB87Dg==
X-Received: by 2002:a05:600c:354c:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bd9e0baca7mr48531675e9.18.1797527522159;
        Thu, 17 Dec 2026 09:12:02 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm145159425e9.6.2026.12.17.09.12.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:12:01 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:12 +0100
Subject: [PATCH v3 22/27] selftests/landlock: Fix messages and comments in
 helper programs
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-selftests-refactor-v3-22-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

* sandbox-and-launch: Describe the actual argument order.
* sandbox-and-launch, wait-pipe, wait-pipe-sandbox: Report failed
  read(2) calls as read failures, not write failures.
* wait-pipe-sandbox: Terminate error messages with a newline, and fix
  comments naming "." instead of the opened "/".

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/sandbox-and-launch.c |  6 +++---
 tools/testing/selftests/landlock/wait-pipe-sandbox.c  | 16 ++++++++--------
 tools/testing/selftests/landlock/wait-pipe.c          |  2 +-
 3 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/tools/testing/selftests/landlock/sandbox-and-launch.c b/tools/testing/selftests/landlock/sandbox-and-launch.c
index 3e32e1a51ac5..8b33ddadc63e 100644
--- a/tools/testing/selftests/landlock/sandbox-and-launch.c
+++ b/tools/testing/selftests/landlock/sandbox-and-launch.c
@@ -25,8 +25,8 @@ int main(int argc, char *argv[])
 	char buf;
 
 	/*
-	 * The first argument must be the file descriptor number of a pipe.
-	 * The second argument must be the program to execute.
+	 * The first argument must be the program to execute.  The second and
+	 * third arguments must be the file descriptor numbers of two pipes.
 	 */
 	if (argc != 4) {
 		fprintf(stderr, "Wrong number of arguments (not three)\n");
@@ -67,7 +67,7 @@ int main(int argc, char *argv[])
 
 	/* Waits for the parent to try to umount. */
 	if (read(pipe_parent, &buf, 1) != 1) {
-		perror("Failed to write to the third argument");
+		perror("Failed to read from the third argument");
 		return 1;
 	}
 
diff --git a/tools/testing/selftests/landlock/wait-pipe-sandbox.c b/tools/testing/selftests/landlock/wait-pipe-sandbox.c
index 87dbc9164430..dbc0c2747e9f 100644
--- a/tools/testing/selftests/landlock/wait-pipe-sandbox.c
+++ b/tools/testing/selftests/landlock/wait-pipe-sandbox.c
@@ -31,7 +31,7 @@ static int sync_with(int pipe_child, int pipe_parent)
 
 	/* Waits for the parent do its test. */
 	if (read(pipe_parent, &buf, 1) != 1) {
-		perror("Failed to write to the second argument");
+		perror("Failed to read from the second argument");
 		return 1;
 	}
 
@@ -65,7 +65,7 @@ int main(int argc, char *argv[])
 
 	/* Tries to send a signal, denied by layer1. */
 	if (!kill(getppid(), 0)) {
-		fprintf(stderr, "Successfully sent a signal to the parent");
+		fprintf(stderr, "Successfully sent a signal to the parent\n");
 		return 1;
 	}
 
@@ -88,13 +88,13 @@ int main(int argc, char *argv[])
 
 	/* Tries to send a signal, denied by layer1. */
 	if (!kill(getppid(), 0)) {
-		fprintf(stderr, "Successfully sent a signal to the parent");
+		fprintf(stderr, "Successfully sent a signal to the parent\n");
 		return 1;
 	}
 
-	/* Tries to open ., denied by layer2. */
+	/* Tries to open /, denied by layer2. */
 	if (open("/", O_RDONLY | O_DIRECTORY | O_CLOEXEC) >= 0) {
-		fprintf(stderr, "Successfully opened /");
+		fprintf(stderr, "Successfully opened /\n");
 		return 1;
 	}
 
@@ -115,15 +115,15 @@ int main(int argc, char *argv[])
 	}
 	close(ruleset_fd);
 
-	/* Tries to open ., denied by layer2. */
+	/* Tries to open /, denied by layer2. */
 	if (open("/", O_RDONLY | O_DIRECTORY | O_CLOEXEC) >= 0) {
-		fprintf(stderr, "Successfully opened /");
+		fprintf(stderr, "Successfully opened /\n");
 		return 1;
 	}
 
 	/* Tries to send a signal, denied by layer3. */
 	if (!kill(getppid(), 0)) {
-		fprintf(stderr, "Successfully sent a signal to the parent");
+		fprintf(stderr, "Successfully sent a signal to the parent\n");
 		return 1;
 	}
 
diff --git a/tools/testing/selftests/landlock/wait-pipe.c b/tools/testing/selftests/landlock/wait-pipe.c
index 0dbcd260a0fa..3cfa4dce5f35 100644
--- a/tools/testing/selftests/landlock/wait-pipe.c
+++ b/tools/testing/selftests/landlock/wait-pipe.c
@@ -34,7 +34,7 @@ int main(int argc, char *argv[])
 
 	/* Waits for the parent do its test. */
 	if (read(pipe_parent, &buf, 1) != 1) {
-		perror("Failed to write to the second argument");
+		perror("Failed to read from the second argument");
 		return 1;
 	}
 

-- 
2.56.1

