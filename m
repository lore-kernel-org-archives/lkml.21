Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.193.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796068356;
	b=yWou9upq7J+76IS4ZwefZ8Oe5LqbUdlE9B4yqItkgUjwz2rTPu7wwqw2SOPsmu2a2BNm
	 rA+/Xq1l1jRxMg5P8Mh7nPz6GQ3nb+lMds3JDnpMDOf9H3b1VSo5jdADwkmdvwqMzu8XG
	 5kda1uzEGIHgkbgoB6zx5LnmBnK1Np7GglQ7eKNKVsT41WPBYvdyuSqrQ3WHLlcVM4dWk
	 tAnj3b5TS+lOpdjHs9LxNOphUgEUYB22EPKhIzRsxOZPFRY/cgPsBbC/p8kAGY2/zH2vR
	 dmz6NTKgF2UDt9Y958T0y/47D517ctzgmVzFnhxxGnMEpXoJTfVfNrRuDHL5iAiZHdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068356;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=9dNSIZoEf119m3qF6Gqg3ivwxSrNIGG5288biiGEHQ8=;
	b=ZRfDhkctj+vxaC8gvraImEt5Yh1ZJmNJWJTUUZfkOvB6LY66LzQSUXkpfP+KY0SA4Pdf
	 5+++gQehyVU+6zye00q/HHGS/BriNRdlsLVXbCXSar+yG4GIQQv8TEJXnaqbo3kEEBo+X
	 iPQ5rsti4UpIfqiw2N0nph13eOxe/RfRhbB6Bj6qhh1sBN0dI2SItokNpyDMo95oiDU2T
	 JVdnZO24IcWyI/OMXVHw47uVnyMJpBVXAubCo4sJ0a0HpViUrzOWTdEP1omYorssy9eoD
	 towz/Q1d6L8T1T3iZk2FUCRupCE4DVtJk59jQaVMCVJhB570GZMxiL6cBbK4FtYrCww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=fovZSzxe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.193.86
Received: from YT6PR01CU002.outbound.protection.outlook.com (mail-canadacentralazon11022086.outbound.protection.outlook.com [40.107.193.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF40606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF40606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=fovZSzxe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FQealLcvmVR1a2YVyJttukVd+02gJ1YFgDh9nEKci5gZMX7NhOt7BY8/Wiuhzyoz3Lb91tpQZ8HMj0eAowLHParTxBgGDXtgIYswqXJZvPevL1godMZ++ABNcRrNmiamgirIcx5ReLrD8NP9p9cNwYpOLkeZAs0spO9flefDzYQKzHrQHacdtvCTWHhS8JqWJ0/xdm/NLYo4CczuqEfdjDjDUVeiq+mjKxD1eWKUcbixU1CVWpPZD4UneQyP1RFKz0ONQSEPkk8psESJKuczVzGP0aCuKo18Bd1lKLKo0fNltK7D96gjIguCB/H/3djl+iAXZ9baUn9Z102xwywlkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9dNSIZoEf119m3qF6Gqg3ivwxSrNIGG5288biiGEHQ8=;
 b=O4RydjGx8l5cq8nQSxTtm/QC2H/FOMwijv70sYBrHVKoIHYhKZ47OxvLBYlVnGuvZrUcOqX2oYqeEykT5LNNx+ZG8oTQGue/SjwDyKf4Yyw+P2sSDG6jaiYhcxeQqC9+bIiNwcAuukmgGyPJD8/oxgcEPBiVclDlq3G6jhWnv6HS/S7v1FN94amkiU1RrUN/JQVi+DK/Z8vMyinyCwf606wBE3ZXgQMxrrm95K9Zqzmquz0H98gb2C9sLEUYzw410XZ88ul3VCP+JoDcwWsqGQdnlEvKZlpK+yZT14X5/H3Xi0Y4Fh/txhDm4HiDUM3sUd9n0VkcvxgFrr3NbxQexA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9dNSIZoEf119m3qF6Gqg3ivwxSrNIGG5288biiGEHQ8=;
 b=fovZSzxebp392cSLfr4I0s4Rz6UTyzzqz7+LsKsyBIz+aSCj9EOxltFODinUX+U2tvEHEfiiUGK+htn66U0fHhZZA9sQN9bDKl0Qe/l1ywL5pISK2U5EZhCcjELyAePX6VjRy7uak1owVW2ZWwnrU5gd7mdJ7KMKBwbZHR1FUVi99/vRYaOh3AAKQBkAaXN5NXX9L83p5iBGleYuNPOe3+tdkHffxLe1x5TuIMAu8fel05vAIvYUzijFfKLxLXwMv/Y3p39yM1pkwevtElYyXWhsLjTk9gSf8ACRyKfLmSnq3GxhKTUtw+yyN+1fSWpAE3Fl0fvbHKqYO9Au8LQDdw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YQBPR0101MB8846.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:59::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 19:52:30 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 19:52:30 +0000
Message-ID: <d783e18e-d543-43db-9d94-2ade40e3c4b6@efficios.com>
Date: Mon, 30 Nov 2026 14:52:28 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
To: Dave Hansen <dave.hansen@intel.com>, Steven Rostedt <rostedt@goodmis.org>
Cc: Valentin Schneider <vschneid@redhat.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, x86@kernel.org, Thomas Gleixner <tglx@linutronix.de>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Josh Poimboeuf <jpoimboe@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Arnd Bergmann <arnd@arndb.de>, Frederic Weisbecker <frederic@kernel.org>,
 "Paul E. McKenney" <paulmck@kernel.org>, Jason Baron <jbaron@akamai.com>,
 Ard Biesheuvel <ardb@kernel.org>, Sami Tolvanen <samitolvanen@google.com>,
 "David S. Miller" <davem@davemloft.net>,
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
 Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett
 <josh@joshtriplett.org>, Boqun Feng <boqun.feng@gmail.com>,
 Uladzislau Rezki <urezki@gmail.com>, Mel Gorman <mgorman@suse.de>,
 Andrew Morton <akpm@linux-foundation.org>,
 Masahiro Yamada <masahiroy@kernel.org>, Han Shen <shenhan@google.com>,
 Rik van Riel <riel@surriel.com>, Jann Horn <jannh@google.com>,
 Dan Carpenter <dan.carpenter@linaro.org>, Oleg Nesterov <oleg@redhat.com>,
 Juri Lelli <juri.lelli@redhat.com>, Clark Williams <williams@redhat.com>,
 Tomas Glozar <tglozar@redhat.com>, Yair Podemsky <ypodemsk@redhat.com>,
 Marcelo Tosatti <mtosatti@redhat.com>, Daniel Wagner <dwagner@suse.de>,
 Petr Tesarik <ptesarik@suse.com>, Shrikanth Hegde <sshegde@linux.ibm.com>,
 Dan Beimborn <Dan.Beimborn@qube-rt.com>,
 Pak Hung Vincent Chiu <pak-hung.chiu@qube-rt.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
 <bd44c11f-6f2f-4b72-ad3f-a8a9af23c4c2@intel.com>
 <20261130124446.72136a89@gandalf.local.home>
 <75c1f916-5696-4ac2-8c47-5d44fa567e98@intel.com>
 <20261130135027.364e6272@gandalf.local.home>
 <85c2ea19-a274-4a64-b8bb-b30ba3b7ef55@intel.com>
 <20261130141551.48e2a4a2@gandalf.local.home>
 <cb598f55-5140-4ebc-a14c-aedb5a808b15@efficios.com>
 <08791bec-73d8-497b-8bd9-4787d5325421@intel.com>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <08791bec-73d8-497b-8bd9-4787d5325421@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4P288CA0086.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d0::20) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YQBPR0101MB8846:EE_
X-MS-Office365-Filtering-Correlation-Id: 364c0326-fe95-4c6b-e8fd-08df4f1b7792
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|4143699003|18002099003|22082099003|3023799007|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022075727099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	W2y9ztG406uqi1JkruyHDXzl+I/rVxGBYDiK5szA9bPaomeI/w2D3JAGcsE0IijnIoTHTMF3elgk5Iky0T0hsk3LfQ8iTDjIRjIKp/hAh1wUC2jnpTDNe9Q9Iy2nr3+XJ/vCNnWQjxAbn6plhU9K0W2Y7VlajQ9dStlCdWn0nHQc7qbw6P3P0gKG8qT9m/ooXJuYfhUF8lWP28BM9O2v4j6J2RGc5wMyt/owxuxl7x4RX4WQD3E9Ed4Jj8B6lQhbLUZ/mxwDl0zr17p4tYNEHErKpE6a5VZxJWtL27SDazcebl7Bc0MZHunJUAvzkszRyf+hHMQIOqoUxKE2FmjN/D0zrzQka6b+poi+XToz+/tE1bTxJZ6N7/7fKUBiLhJxA2XqQ9rNvwPel4J8P2uD57OqSrZAZGYN4en0IRmvwOGXaYt5QoQCBpJR03QtawYmw1OBeYL/zEmhhnaGMQXPWXhs0MwVjqMtWo+cwUC02uP7sPWwz5Z/6xhTOmftlugeN8uxg+oKUe2dN7nbNjMz1cNTXR0MoJfKF/7rlJZeshlf6ojjG8L642RAZZresw/VPjGA4Jjal6Iw5DEHlPVc7voTrgH/VDPqmOVlgvFbrRM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(4143699003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OW45Mi9TNHV2YW1seXRHN1FGcUl5T3BaSzRmSGtFaE85aWRiMm9QazMrT2FZ?=
 =?utf-8?B?ZzVxSW5iNjlNY3prT1RrSWhLdFhCb1BRbGFFTzd3KzM4ZmwvY3pUUDBIOEJL?=
 =?utf-8?B?UG1YcW05aWFUcldrUXZCTCtJQmcxSHZYS0k2YWpXbFQwVDB4SVFvbitLa2xi?=
 =?utf-8?B?U3FRVTNTS3ducko4QUpLL2lUcE1rYlM5NGJ2OE4zZTNZYjN5dElYblQyNDJl?=
 =?utf-8?B?VVVBbkhoZjRDVlM4TmczRHA1WkkxREgvVkJNYTVRajlnbGdaZm5uMGFqMUhZ?=
 =?utf-8?B?bXgwb1crZmxnaHgxVHREVjZLSXNBTko4UUE2bFByL09TVEkzMnV1SlRqaUpl?=
 =?utf-8?B?RTJqT21CREdGdXJYVEIzMjB4dE5vejdKWnJVdkNTWjk3Q3FhUzlaNzdndy80?=
 =?utf-8?B?R1pOZit2VG1nN1FaamRXSTFYKzlrVzZ5dTY1N05kNWRzUjlDWlRuN1F1dlBl?=
 =?utf-8?B?Q3pzd25BR0hpTmlIaDVzVzZKd214OUEvbzZ0TFA2ajdyY3lHM2pMLzB4aDJR?=
 =?utf-8?B?R0RvOGVNVTRvbk9Kcm1EOW8xVnBKeEU2MTlsYVlWYitaL09sMm9zUDQ1cXE0?=
 =?utf-8?B?bU43VDRiWWFFMjFmZWw3aGlvTU5IMkc5T1pmQmQ0b0l2bUkreUFaOVB6Z09N?=
 =?utf-8?B?NFhkSXRHTzQxRGpMdUJ2QmROcWJ5MkpsaWNST3JabURPaEpFN2hwcFQ5aUp4?=
 =?utf-8?B?cXFuYlJOekxNcWRhejMyeEFaeFM0UjFNOEZ6MUxPZ1BIRWZMK0JidG1KakJt?=
 =?utf-8?B?NTdOYTl4U0t1RUxsRFpRVHVyKzVVY0ZKTCs5eVdhdE41UUNYWlFxWlpHcjQ3?=
 =?utf-8?B?TDhSK25DZ2crMTdESzBlOTJtd0x1M3hNYVd0dmxWR1RsYUVvSzJZVkZXVEd1?=
 =?utf-8?B?QkRjVVJISjN5VDR1SjV0cGtuZUxoazN4eHp0TU9RV1h3YUhDZWFUSmppMUJW?=
 =?utf-8?B?Z25RdVpIdnlEU2g2QUoyM1hpS1l5MU5wL1VFekpVYzhiWEZKVTNkUEVTTUIv?=
 =?utf-8?B?UjU5SjBiS2FqNXovM01MTW5IM1Raa044cmRFY0ZGQ2hvMVZxblhFZHZaVVUy?=
 =?utf-8?B?MkNPRGoxWGNYeHRaRGFnd1N4cllzMnp3dFZ4VklnQjh4RlJ1QjF4WG1NZldL?=
 =?utf-8?B?VDQxRlczODFRaEZQaENueis0cU41UVBnY0ljckhuSHFvdUcyeDZoVzFpRWxN?=
 =?utf-8?B?aG15RVRpMHdQSjBoeFFiYTRYTktEdFlOZTdCQ1lhZWtFNnp4ZnNreVo0UktI?=
 =?utf-8?B?elVxTWhyYTNQYi9qSnM3RCtOdk4vc01uTE5kS3lPMUlIcGo2NEd1ZnVJSzdD?=
 =?utf-8?B?Rk9tMFh0ZkdsOFJqNDBZQlNXL1JKTk5MeVlNSlgrWFZYa3hibFlnU1FaL0ZN?=
 =?utf-8?B?c1ZwZTlNT20zQUtFSDNVNDJTcXVCTjRvRVJHa1VoamlITEV1aG1SbGY5UExP?=
 =?utf-8?B?L0pFa1BndExmZThMMTVrTkgwWEpxN2lPdmRzdUh5c0NxeUxsY2p0Y21BL1Z1?=
 =?utf-8?B?OHdzbWtTUkF5U2c4RHZDaTNxL3A2UzI4UDVpZ0trRUNKb3FmYmkrMi9xVm5X?=
 =?utf-8?B?b0JQZU0rL2t4RlYvNmpHM1FWTS80WUp5V3EyQlpacVpXQUFNY1daQk5qS3E0?=
 =?utf-8?B?N2FQNnd2cFpJbHpHakhBQi9jVytKQnE2Rlg4YzkzbGFCZXIyd0NVVzVJU080?=
 =?utf-8?B?S3NqNzZRUk9ZTFQ3U0QyZFRkb3FtMG9hOWRPSGtybnN1Q0tFT0g1OVFNMTZ3?=
 =?utf-8?B?YUU4K1RFZHdXSWlOUm1TTkxnL05wWHltdTBBdXFqRFgvVnBLYnRRRTVFaUZa?=
 =?utf-8?B?NnFsOHg4dHo0YzlGdk9MeEQwV1RFRC82UnlQank4dXhISUFXK2hicXFaRFl0?=
 =?utf-8?B?d0I0MEdhNWRCbC9CcFBKZFI4YWJ0V1JEeFZVZWRoZytsbnJhYmQxeEZTdzlP?=
 =?utf-8?B?c0ZFd1pyTUI3aUc0L2VmTjNPOC9mZmVsdll1R2xGZ3hSSHZXT1NLd0tKVTZI?=
 =?utf-8?B?Wk1oN04yMjJFYlp5VEN6Z01FOEtaYnRwQ0ozWVNmbnJNUTFtdGtGcExxWXhM?=
 =?utf-8?B?bGpEZEZWMXNBNzZwNkJGUXZYU2NvaWJvRThWYkEzYTA1d002eFU0L3RJdlBw?=
 =?utf-8?B?VmxaSmNwejU3SnJkSnZNRkNDRWUzeldONXRXV084cEJCMHpCbGt2YTN5QnQz?=
 =?utf-8?B?RUtFd1BOdXU2Tlg2QTM0UU9xcDhZaU9oY1JYbXJETDFzWkpGN1lEK3BNSDVi?=
 =?utf-8?B?VTl2THVtNkZoamhNYXdsS0JwMWxzSDVzRXdscjk2OGVZOXN0amtXYzl5ME9E?=
 =?utf-8?B?dTEvVFJSTllQMWJyZmxjVHFBSzhFSFBmNmkvSCthaHd6STVzc243N1ZhSTE2?=
 =?utf-8?Q?1zGfB2Z/cU8aN07M=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 364c0326-fe95-4c6b-e8fd-08df4f1b7792
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 19:52:29.9601
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4/Puvonj6Xh8M5u3VLHBQTG4Uno1kpeoKhrWU2zdZwnii1ifOXrsu77MkgrQ+ikMTeXWiYY0TfQydkENhfpfSCY99vnneHiRFclEz35Ul+M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YQBPR0101MB8846

On 2026-11-30 14:40, Dave Hansen wrote:
> On 11/30/26 11:31, Mathieu Desnoyers wrote:
>> 1- the kernel needs to learn about quiescence of all CPUs (e.g. context
>>    synchronizing instructions) when it does code patching.
> 
> There was also an attempt to "quiesce" the TLB invalidation IPIs. That
> one means that the TLB needs to be flushed on the way back in to the
> kernel as well.

AFAIU that would be required for TLB entires pointing to kernel pages.

> 
> There are a whole lot of moving parts on this one. :)

In addition to flush TLB on kernel entry, TLB entries pointing
to userspace memory are also a separate concern, right ?

Thanks,

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
